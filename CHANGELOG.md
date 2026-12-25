# Wackd - historique des modifications

## 2.3.0 (25 déc. 2026)
- MODE et KRAZY changent sans clic ni balayage parasite.
- Une source stéréo garde son image : le son direct reste à sa place à gauche et à droite, seul l'effet est ajouté.
- Pédale d'expression : sa course réelle est apprise en jouant (0 et 100 % atteints même si elle n'envoie pas tout de 0 à 127), avec une petite zone morte à chaque butée.
- Footswitch MIDI : choix « Latching » (127 = On / 0 = Off) ou « Momentary » (chaque appui inverse) dans le menu MIDI, qui fonctionne maintenant ; rappel du Program Change.
- Inverseurs : la position choisie (CHORUS / FLANGER, NORMAL / WACK'D) est écrite à pleine encre, l'autre est estompée.
- Potards nets en mouvement (plus de flou), images de la façade, de la LED et de la jauge plus nettes à toutes les tailles de fenêtre et sur les écrans à 125 / 150 %.
- Ligne d'état : elle remplace le nom du preset tout de suite, sans fondu croisé (plus aucun scintillement).
- Noms des menus et des réglages avec une majuscule à chaque mot.
- La fin de l'effet n'est plus coupée par REAPER quand la réinjection est forte.
- Compilation locale simplifiée (build_windows.bat, build_macos.sh).

## 2.2.2 (20 déc. 2026)
- Nom de fabricant « Nine Hands DSP » au lieu de « NINE HANDS | DSP » : REAPER range désormais le plugin dans le dossier « Nine Hands DSP » (il coupait l'ancien nom au « | » et affichait « NINE HANDS »). Les projets existants retrouvent le plugin normalement.

## 2.2.1 (30 nov. 2026)
- Taille de la fenetre : a chaque ouverture d'un projet, d'une chaine ou d'un preset, la fenetre s'ouvre a la taille par defaut choisie (clic droit > Plugin size > Default size). Une taille choisie pour une seule fenetre reste valable jusqu'a la fermeture de REAPER.

