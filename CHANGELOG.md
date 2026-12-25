# Wackd - historique des modifications

## 2.5.1 (25 déc. 2026)
- Une taille de fenêtre changée à la main (menu Plugin Size ou coin tiré à la souris) vaut tant que la session est ouverte, même si la fenêtre est fermée puis rouverte. Elle n'est plus enregistrée : à la réouverture du projet, la fenêtre est à la taille par défaut.

## 2.5.0 (25 déc. 2026)
- La fenêtre s'ouvre tout de suite à la bonne taille : la taille par défaut choisie, jamais une autre avant.
- Une taille changée dans une fenêtre (menu Plugin Size ou coin tiré à la souris) est gardée, à la taille exacte, et enregistrée avec le projet.
- Default Size : une taille par défaut pour ce plugin (This Plugin) ou pour tous les plugins NINE HANDS | DSP (All My Plugins). Le dernier choix gagne : il s'applique à toutes les fenêtres, dans tous les projets.
- Un preset rappelé ou une annulation ne change jamais la taille d'une fenêtre.

## 2.4.0 (25 déc. 2026)
- Presets dans un dossier : Load User Preset, Save User Preset et Preset Folder (clic sur la barre de presets ou clic droit) enregistrent et chargent autant de presets que voulu dans le dossier choisi, sous-dossiers compris. Un dossier par pédale, ou un seul pour toutes les pédales.
- Les anciens presets User 1 à 9 sont repris automatiquement dans ce dossier.
- Barre de presets : les flèches ◀ ▶ restent toujours affichées, même pendant un réglage, et parcourent les presets d'usine puis ceux du dossier.
- Le menu des presets s'ouvre centré sur la barre.
- L'écran des presets n'est plus jamais vide : le nom du preset reste affiché, suivi de « * » dès qu'un réglage a changé.
- Taille par défaut de la fenêtre : elle est gardée dans tous les cas (projet rouvert, chaîne ou preset rappelé), et les fenêtres déjà ouvertes la suivent.
- Menus communs avec une majuscule à chaque mot.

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

