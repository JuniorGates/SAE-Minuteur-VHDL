# ⏱️ SAE 1.01 – Minuteur de cuisson des œufs en VHDL

## 📌 Présentation du projet

Ce projet est réalisé dans le cadre de la SAE 1.01 du BUT Génie Électrique et Informatique Industrielle (GEII) à l'IUT du Littoral Côte d'Opale.

L'objectif est de concevoir et programmer un minuteur numérique destiné à la cuisson des œufs. Il permet à l'utilisateur de sélectionner un temps de cuisson, de suivre le décompte grâce à un affichage lumineux et d'être averti lorsque le temps est écoulé.

Le système est développé en langage **VHDL** sous **Xilinx Vivado** et utilise le FPGA Artix-7 A35T de la carte Basys3.

## ⚙️ Fonctionnement du minuteur

Le fonctionnement du système repose sur trois états principaux :

- **ATTENTE :** le minuteur est à l'arrêt. L'utilisateur peut ajouter du temps ou démarrer le décompte.
- **DECOMPTE :** le temps de cuisson diminue seconde après seconde. L'utilisateur peut mettre le minuteur en pause ou ajouter du temps.
- **FIN :** le temps est écoulé. Les LED clignotent et le buzzer signale la fin de cuisson. Un appui sur Start/Stop permet de réinitialiser le cycle.

## 🎛️ Commandes utilisateur

Le système comporte deux boutons poussoirs :

- **Start/Stop :** permet de démarrer le minuteur, de mettre le décompte en pause et d'acquitter la fin du cycle.
- **+15 secondes :** permet d'ajouter 15 secondes au temps de cuisson, aussi bien en attente que pendant le décompte.

## ⏳ Gestion du temps

- Temps initial : **180 secondes (3 minutes)**.
- Temps maximal : **240 secondes (4 minutes)**.
- Incrémentation : **15 secondes par appui**.
- Décompte : diminution d'une seconde à chaque seconde écoulée.

Le temps maximal est limité à 4 minutes afin d'éviter tout dépassement.

## 💡 Affichage du temps restant

Le temps restant est visualisé à l'aide de 11 LED disposées en arc de cercle :

- **5 LED rouges :** chacune représente 30 secondes.
- **6 LED vertes :** chacune représente 15 secondes.

Les LED s'éteignent progressivement au fur et à mesure du décompte.

Le nombre de LED vertes disponibles pour l'affichage évolue en fonction du temps ajouté par l'utilisateur.

## 🔊 Signalisation

Lorsque le temps de cuisson est écoulé :

- Les 11 LED clignotent.
- Le buzzer est activé avec un signal clignotant.
- Le système reste dans l'état FIN jusqu'à l'acquittement par le bouton Start/Stop.

Une LED supplémentaire clignote également à une fréquence de 1 Hz pendant le décompte et la phase de fin.

## 🛠️ Gestion des boutons

Afin d'assurer une utilisation fiable des commandes, le programme intègre :

- Une synchronisation des signaux des boutons sur l'horloge du FPGA.
- Un système anti-rebond numérique.
- Une détection des appuis pour éviter la prise en compte répétée d'un même appui.

## 🖥️ Environnement de développement

| Outil / Technologie | Utilisation |
|---|---|
| VHDL | Programmation de la logique numérique |
| Xilinx Vivado | Développement et programmation du FPGA |
| FPGA Artix-7 A35T | Traitement numérique |
| Basys3 | Carte de développement |
| Fichier XDC | Affectation des broches du FPGA |

## 📂 Organisation du dépôt

```text
SAE-Minuteur-VHDL/
│
├── README.md
├── essai3.vhd
└── contraintes.xdc
```

### Description des fichiers

- **essai3.vhd :** contient le programme principal du minuteur, la machine à états, la gestion du temps, les commandes et l'affichage des LED.
- **contraintes.xdc :** définit l'affectation des broches du FPGA aux entrées et sorties du système.
- **README.md :** présente le projet et décrit son fonctionnement.

## 🔌 Réalisation matérielle

Le projet comprend également une carte électronique dédiée regroupant les différents éléments nécessaires au fonctionnement du minuteur :

- LED rouges et vertes.
- Boutons poussoirs Start/Stop et +15 secondes.
- Buzzer.
- Composants électroniques associés.
![Carte électronique du minuteur](carte-minuteur.jpg)
La carte électronique est interconnectée à la carte Basys3 à travers les connecteurs d'extension JB et JC.

## 📷 Photos du projet

La photographie de la carte électronique et les captures de simulation pourront être ajoutées dans cette section.

## 🎯 Objectifs pédagogiques

Ce projet permet de mettre en pratique plusieurs compétences du BUT GEII :

- Conception de systèmes numériques.
- Programmation en langage VHDL.
- Utilisation d'une machine à états finis.
- Gestion des signaux d'entrée et de sortie.
- Synchronisation et anti-rebond des boutons poussoirs.
- Utilisation d'un FPGA et de l'environnement Vivado.
- Mise en œuvre d'une carte électronique.

## Auteur
Messan Kouma Junior AMEGNIDO

Projet académique réalisé dans le cadre de la SAE 1.01 – BUT GEII.

**IUT du Littoral Côte d'Opale**
