# ============================================================
# HORLOGE SYSTÈME
# ============================================================
set_property PACKAGE_PIN W5 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports clk]

# Configuration tension banque 14 (3.3 V)
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]

# ============================================================
# BOUTONS BASYS3
# ============================================================
# Start / Stop -> BTNR
set_property PACKAGE_PIN R18 [get_ports btn_start]
set_property IOSTANDARD LVCMOS33 [get_ports btn_start]

# +15 secondes -> BTNL
set_property PACKAGE_PIN N17 [get_ports btn_add]
set_property IOSTANDARD LVCMOS33 [get_ports btn_add]

# ============================================================
# LED CLIGNOTANTE (LED 7 / D7 centrale sur Pmod JB3)
# ============================================================
set_property PACKAGE_PIN B15 [get_ports led_blink]
set_property IOSTANDARD LVCMOS33 [get_ports led_blink]

# ============================================================
# BUZZER (Pmod JC3)
# ============================================================
set_property PACKAGE_PIN P17 [get_ports buzzer]
set_property IOSTANDARD LVCMOS33 [get_ports buzzer]

# ============================================================
# BARRE DE 11 LEDS (ordre d'extinction corrigé)
# ============================================================
# led9  -> JC7
set_property PACKAGE_PIN L17 [get_ports {leds[0]}]

# led4  -> JB10
set_property PACKAGE_PIN C16 [get_ports {leds[1]}]

# led8  -> JB4
set_property PACKAGE_PIN B16 [get_ports {leds[2]}]

# led6  -> JB2
set_property PACKAGE_PIN A16 [get_ports {leds[3]}]

# led5  -> JB1
set_property PACKAGE_PIN A14 [get_ports {leds[4]}]

# led1  -> JB7
set_property PACKAGE_PIN A15 [get_ports {leds[5]}]

# led2  -> JB8 (corrigé en A17)
set_property PACKAGE_PIN A17 [get_ports {leds[6]}]

# led3  -> JB9
set_property PACKAGE_PIN C15 [get_ports {leds[7]}]

# led12 -> JC2
set_property PACKAGE_PIN M18 [get_ports {leds[8]}]

# led11 -> JC1
set_property PACKAGE_PIN K17 [get_ports {leds[9]}]

# led10 -> JC8
set_property PACKAGE_PIN M19 [get_ports {leds[10]}]

# Standard électrique pour toutes les LED de la barre
set_property IOSTANDARD LVCMOS33 [get_ports {leds[0] leds[1] leds[2] leds[3] leds[4] leds[5] leds[6] leds[7] leds[8] leds[9] leds[10]}]