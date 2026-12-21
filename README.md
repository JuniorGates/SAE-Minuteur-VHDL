# ⏱️ SAE 1.01 – Minuteur de cuisson des œufs

## Présentation du projet

Projet réalisé dans le cadre de la SAE 1.01 du BUT Génie Électrique et Informatique Industrielle (GEII) à l'IUT du Littoral Côte d'Opale.

L'objectif est de concevoir un minuteur numérique destiné à la cuisson des œufs. Le système permet de sélectionner un temps de cuisson, de suivre son évolution grâce à des LED et d'être averti lorsque le temps est écoulé.

La commande du minuteur est programmée en VHDL à l'aide du logiciel Xilinx Vivado et repose sur un FPGA Artix-7 A35T présent sur la carte Basys3.

## Fonctionnalités du minuteur

- Temps initial de 3 minutes.
- Ajout de 15 secondes à chaque appui sur le bouton dédié.
- Démarrage et arrêt du décompte avec le bouton Start/Stop.
- Visualisation du temps restant grâce à 11 LED disposées en arc de cercle :
  - 5 LED rouges représentant chacune 30 secondes.
  - 6 LED vertes représentant chacune 15 secondes.
- Extinction progressive des LED pendant le décompte.
- Activation d'un buzzer lorsque le temps est écoulé.
- Clignotement de toutes les LED en fin de cuisson.
- Acquittement de la fin du cycle avec le bouton Start/Stop.
- Clignotement d'une LED supplémentaire à une fréquence de 1 Hz.

## Matériel et logiciels utilisés

- FPGA Artix-7 A35T.
- Carte de développement Basys3.
- Carte électronique dédiée avec LED, boutons poussoirs et buzzer.
- Xilinx Vivado.
- Langage VHDL.

## Organisation des fichiers

| Fichier | Description |
|---|---|
| `minuteur.vhd` | Programme principal décrivant le fonctionnement du minuteur en VHDL. |
| `contraintes.xdc` | Affectation des broches du FPGA aux entrées et sorties du système. |
| `README.md` | Documentation et présentation du projet. |

## Réalisation matérielle

Le projet comprend également une carte électronique dédiée regroupant les éléments nécessaires à l'utilisation du minuteur : LED de signalisation, boutons poussoirs et buzzer.

La carte électronique est reliée à la carte Basys3 par les connecteurs d'extension JB et JC.

## Objectifs pédagogiques

- Programmer un système numérique en langage VHDL.
- Utiliser Xilinx Vivado pour développer et programmer un FPGA.
- Configurer les entrées et sorties à l'aide d'un fichier de contraintes XDC.
- Mettre en œuvre des composants électroniques.
- Concevoir et valider un système numérique répondant à un cahier des charges.

## Auteur
Messan Kouma Junior AMEGNIDO

Projet académique réalisé dans le cadre de la SAE 1.01 – BUT GEII.

**IUT du Littoral Côte d'Opale**
