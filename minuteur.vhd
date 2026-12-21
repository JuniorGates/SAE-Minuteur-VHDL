----------------------------------------------------------------------------------
-- Company: IUT Calais
-- Engineer: Messan Kouma Junior AMEGNIDO
-- 
-- Create Date: 14.12.2026 22:51:28
-- Design Name: 
-- Module Name: SAE project
-- Project Name: Minuteur 
-- Target Devices: Basys3 FPGA
-- Tool Versions: 3.0
-- Description: 
-----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.std_logic_unsigned.all;

entity minuteur is

    generic (
        CYCLES_SECONDE : positive := 100000000;
        CYCLES_REBOND  : positive := 2000000
    );

    port (
        clk       : in  STD_LOGIC;
        btn_start : in  STD_LOGIC;
        btn_add   : in  STD_LOGIC;
        leds      : out STD_LOGIC_VECTOR(10 downto 0);
        led_blink : out STD_LOGIC;
        buzzer    : out STD_LOGIC
    );

end minuteur;

architecture Behavioral of minuteur is

    type etat_type is (ATTENTE, DECOMPTE, FIN);
    signal etat : etat_type := ATTENTE;
    
     -- Gérer le sens d'extinction
    signal nb_greens_max : integer range 2 to 6 := 2;

    constant TEMPS_INITIAL : integer := 180;
    constant TEMPS_MAX     : integer := 240;

    signal temps_restant :
        integer range 0 to TEMPS_MAX := TEMPS_INITIAL;

    signal compteur :
        integer range 0 to CYCLES_SECONDE-1 := 0;

    constant DEMI_SECONDE : positive :=
        (CYCLES_SECONDE + 1) / 2;

    signal compteur_blink :
        integer range 0 to DEMI_SECONDE-1 := 0;

    signal clignotement : STD_LOGIC := '0';

    -- Synchronisation des boutons
    signal start_meta : STD_LOGIC := '0';
    signal start_sync : STD_LOGIC := '0';

    signal add_meta : STD_LOGIC := '0';
    signal add_sync : STD_LOGIC := '0';

    -- Anti-rebond
    signal start_stable : STD_LOGIC := '0';
    signal add_stable   : STD_LOGIC := '0';

    signal compteur_start :
        integer range 0 to CYCLES_REBOND-1 := 0;

    signal compteur_add :
        integer range 0 to CYCLES_REBOND-1 := 0;

    signal start_pulse : STD_LOGIC := '0';
    signal add_pulse   : STD_LOGIC := '0';

    -- Autorisation apres relachement du bouton
    signal start_autorise : STD_LOGIC := '0';
    
   
begin

    --------------------------------------------------
    -- SYNCHRONISATION ET ANTI-REBOND
    --------------------------------------------------

    process(clk)
    begin

        if rising_edge(clk) then

            start_meta <=  not btn_start;
            start_sync <= start_meta;

            add_meta <= not btn_add;
            add_sync <= add_meta;

            start_pulse <= '0';
            add_pulse   <= '0';

            -- Bouton START / STOP

            if start_sync = start_stable then

                compteur_start <= 0;

            elsif compteur_start = CYCLES_REBOND-1 then

                compteur_start <= 0;
                start_stable <= start_sync;

                if start_sync = '1' then

                    if start_autorise = '1' then
                        start_pulse <= '1';
                    end if;

                    start_autorise <= '0';

                end if;

            else

                compteur_start <= compteur_start + 1;

            end if;

            -- Autorisation d'un nouvel appui

            if start_sync = '0' and
               start_stable = '0' then

                start_autorise <= '1';

            end if;

            -- Bouton ADD

            if add_sync = add_stable then

                compteur_add <= 0;

            elsif compteur_add = CYCLES_REBOND-1 then

                compteur_add <= 0;
                add_stable <= add_sync;

                if add_sync = '1' then
                    add_pulse <= '1';
                end if;

            else

                compteur_add <= compteur_add + 1;

            end if;

        end if;

    end process;

    --------------------------------------------------
       --------------------------------------------------
    -- MACHINE A TROIS ETATS
    --------------------------------------------------

    process(clk)

        variable nouveau_temps : integer range 0 to 255;

    begin

        if rising_edge(clk) then

            nouveau_temps := temps_restant;

            case etat is

                --------------------------------------
                -- ATTENTE : AUCUN DECOMPTE
                --------------------------------------

                when ATTENTE =>

                    if add_pulse = '1' then

                        nouveau_temps :=
                            nouveau_temps + 15;

                        if nouveau_temps > TEMPS_MAX then
                            nouveau_temps := TEMPS_MAX;
                        end if;

                        if nb_greens_max < 6 then
                            nb_greens_max <= nb_greens_max + 1;
                        end if;

                    end if;

                    -- Demarrage uniquement sur appui

                    if start_pulse = '1' then

                        etat <= DECOMPTE;

                    end if;

                --------------------------------------
                -- DECOMPTE
                --------------------------------------

                when DECOMPTE =>

                    -- START devient STOP

                    if start_pulse = '1' then

                        etat <= ATTENTE;

                    else

                        if compteur = CYCLES_SECONDE-1 then

                            compteur <= 0;

                            if nouveau_temps > 0 then

                                nouveau_temps :=
                                    nouveau_temps - 1;

                            end if;

                        else

                            compteur <= compteur + 1;

                        end if;

                        -- Ajout de 15 secondes

                        if add_pulse = '1' then

                            nouveau_temps :=
                                nouveau_temps + 15;

                            if nouveau_temps > TEMPS_MAX then
                                nouveau_temps := TEMPS_MAX;
                            end if;

                            if nb_greens_max < 6 then
                                nb_greens_max <= nb_greens_max + 1;
                            end if;

                        end if;

                        -- Fin du decompte

                        if nouveau_temps = 0 then

                            etat <= FIN;
                            compteur <= 0;

                        end if;

                    end if;

                --------------------------------------
                -- FIN : ALARME
                --------------------------------------

                when FIN =>

                    compteur <= 0;

                    if start_pulse = '1' then

                        nouveau_temps := TEMPS_INITIAL;
                        nb_greens_max <= 2;
                        etat <= ATTENTE;

                    end if;

            end case;

            temps_restant <= nouveau_temps;

        end if;

    end process;
    --------------------------------------------------
    -- CLIGNOTEMENT
    --------------------------------------------------

    process(clk)
    begin

        if rising_edge(clk) then

            if etat = ATTENTE then

                compteur_blink <= 0;
                clignotement <= '0';

            elsif compteur_blink = DEMI_SECONDE-1 then

                compteur_blink <= 0;
                clignotement <= not clignotement;

            else

                compteur_blink <= compteur_blink + 1;

            end if;

        end if;

    end process;

        --------------------------------------------------
    -- AFFICHAGE DES LED
    --------------------------------------------------

    process(temps_restant, etat, clignotement, nb_greens_max)

        variable affichage :
            STD_LOGIC_VECTOR(10 downto 0);

        variable nb_reds   : integer range 0 to 5;
        variable nb_greens : integer range 0 to 6;
        variable debut     : integer range 0 to 11;
        variable fin_leds  : integer range 0 to 10;  -- renommée
        variable temps_vert : integer;

    begin

        affichage  := (others => '0');
        nb_reds    := 0;
        nb_greens  := 0;
        debut      := 0;
        fin_leds   := 0;
        temps_vert := 0;

        case etat is

            when FIN =>

                affichage := (others => clignotement);

            when others =>  -- ATTENTE ou DECOMPTE

                temps_vert := nb_greens_max * 15;
                fin_leds   := 4 + nb_greens_max;

                if temps_restant > temps_vert then

                    nb_reds := (temps_restant - temps_vert + 29) / 30;

                    if nb_reds > 5 then
                        nb_reds := 5;
                    end if;

                    debut := 5 - nb_reds;

                else

                    nb_reds   := 0;
                    nb_greens := (temps_restant + 14) / 15;

                    if nb_greens > nb_greens_max then
                        nb_greens := nb_greens_max;
                    end if;

                    debut := 5 + nb_greens_max - nb_greens;

                end if;

                for i in 0 to 10 loop
                    if (i >= debut) and (i <= fin_leds) then
                        affichage(i) := '1';
                    end if;
                end loop;

        end case;

        leds <= affichage;

    end process;
    
    ----------------------------------------------------
    -- LED CENTRALE ET BUZZER
    --------------------------------------------------

    led_blink <= clignotement
        when etat = DECOMPTE or etat = FIN
        else '0';

    buzzer <= clignotement when etat = FIN else '0';

end Behavioral;
