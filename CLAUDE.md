# Boîtier TPU GoPro HERO11 Mini – fixation 4 doigts (drone iFlight Nazgul F5D)

## Objectif
Boîtier TPU pour GoPro HERO11 Mini, fixé sur le support GoPro (3 doigts) du Nazgul F5D.
Fixation « 4 doigts » en haut : **doigt TPU | 2 pieds pliants GoPro | doigt TPU**.
En cas de crash, la caméra est retenue à la fois par ses propres pieds et par le boîtier.

## Caméra (celle de Thomas)
- GoPro HERO11 Black Mini : 52.4 (l) × 51.2 (h) × 38 (p, objectif compris) mm.
- D'origine, 2 paires de pieds pliants : dessous + dos. **La paire du dos a été démontée** (2026-12-11) : seule reste la paire du dessous. Ne pas prévoir de dégagement pour des pieds au dos.

## Mise en place de la caméra (analyse du maillage, 2026-12-10)
- Le boîtier est un « tube » : dos plein, dessus (2 découpes boutons), cadre avant (fenêtre objectif + visière), fond ; **ouvert à gauche et à droite (±y)**. La caméra remplit la section → elle ne peut entrer qu'en glissant selon y (le TPU se déforme pour la bosse de l'objectif), sans pouvoir basculer.
- **Pieds dépliés, impossible** : ils butent sur le fond (plein pour |y| > 9.45) puis sur le doigt TPU.
- Procédure prévue : glisser la caméra **pieds repliés**, puis **déplier les pieds à travers l'ouverture du fond** ; inverse pour retirer.

## Fichiers
| Fichier | Rôle |
|---|---|
| `Gopro 11 Mini Case.3mf` | Original, **ne pas modifier** (Krejouche, Printables 1053934, CC BY-NC 4.0 ; remix de « GoPro Hero 11 Black Mini FPV drone mount » par FpvBeyondEarth). |
| `gopro11mini_case_body.stl` | Original **sans ses doigts, fond fermé**. Base importée par le `.scad`. Normal qu'il n'ait pas de doigts. |
| `Gopro 11 Mini Case - 4 doigts.scad` | **Source paramétrique** (OpenSCAD) : ajoute les 2 doigts TPU, le trou M5 et l'ouverture du fond. |
| `Gopro 11 Mini Case - 4 doigts.3mf` | Pièce finie à imprimer (générée par édition directe du maillage, équivalente au rendu du `.scad`). |
| `Gopro 11 Mini Case - 4 doigts (aperçu).png` | Aperçu de la pièce finie. |
| `README.md`, `LICENSE` | Présentation publique (en anglais) + licence CC BY-NC 4.0 (imposée par l'original). |
| `gopro-hero-11-mini-mount-model_files/` | Page Printables (PDF) + copie de l'original. **Local uniquement** (ignoré par git, ne pas redistribuer). |

Pour modifier : éditer le `.scad` → F6 → Exporter en 3MF (remplace le `.3mf`). Garder le `.scad` et le STL du corps dans le même dossier (import relatif).
OpenSCAD installé via `brew install --cask openscad@snapshot` (moteur Manifold, rendu rapide). Activer *Design > Automatic Reload and Preview* pour suivre les modifications.

## Dépôt git
- Emplacement : `~/Workspace/perso/gopro11mini-mount` (sorti de Synology Drive le 2026-12-10 : git dans un dossier synchronisé risque la corruption).
- Remote : GitHub `Thomas-Baeckeroot/gopro11mini-mount`.
- Après chaque modification du `.scad`, régénérer et committer le `.3mf` (et l'aperçu `.png` si la forme change) dans le même commit.
Le corps importé est un maillage figé : seuls doigts, trou, ouverture et axe sont paramétriques.

## Repère du boîtier (mm)
- z vers le haut ; axe de la vis parallèle à **y** (largeur de la caméra) ; caméra centrée en **y = 0**.
- Fond du boîtier : dessous à **z = 8.0**, dessus (où repose la caméra) à **z = 9.6** (épaisseur 1.6).
- Paroi arrière : face intérieure **x = -11.4** (extérieure x = -13.0). Paroi avant : face intérieure x = 20.4.
- Partie plane du fond : dessous x ∈ [-9.256, 17.5], dessus x ∈ [-8.476, 17.5], y ∈ [-26.5, 26.5].
- Axe du trou de vis : **(x = 0, z = 0)**, soit 9.6 mm sous la caméra et 11.4 mm de sa face arrière.
- Original : 2 doigts à |y| ∈ [1.55, 4.75] (3.2 mm, écart 3.1), trou Ø5.2, bout arrondi R7.5 ; supprimés.

## Paramètres actuels (`.scad` et `.3mf`)
- `ecart_doigts = 19.0` : écart intérieur entre doigts TPU. Largeur extérieure mesurée des 3 doigts du support du drone = **18.9 mm** → 0.05 mm de jeu par côté (choisi car le TPU imprimé sort souvent un peu plus épais ; mettre 18.9 pour un serrage exact).
- `epaisseur_doigt = 5.0` (demandé par Thomas) → doigts TPU à |y| ∈ [9.5, 14.5].
- `rayon_doigt = 7.5`, `diametre_trou = 5.2` (M5), attache sous le fond x ∈ [-8.95, 16.5] (profil = enveloppe convexe du bout arrondi et de l'attache).
- Ouverture du fond : x ∈ [-8.0, 16.5], |y| ≤ 9.45 (= demi-largeur du support) — laisse passer les pieds GoPro (dépliés et pendant le dépliage vers l'avant) et les doigts extérieurs du support.

## Visserie
Empilement total = 19.0 + 2 × 5.0 = **29 mm** → vis à molette GoPro trop courte.
Utiliser **M5 × 35 minimum (× 40 pour la marge) + écrou nylstop** côté extérieur. Si le support du drone a un écrou encastré, le doigt TPU le recouvre : mettre l'écrou à l'extérieur.

## À vérifier (non confirmé)
- **Position des pieds GoPro dépliés** : supposée identique aux doigts d'origine du boîtier (axe à 9.6 mm sous la caméra, 11.4 mm de la face arrière, centré). Si mesure différente → modifier `axe_sous_camera` / `axe_depuis_arriere` dans le `.scad`.
- Sens de pliage des pieds GoPro supposé vers l'avant (+x) ; l'ouverture couvre x ∈ [-8, 16.5].
  Introuvable en ligne (pas de CAO officielle ; modèles Cults3D/RenderHub peu fiables). Test proposé : fenêtre 24.5 × 18.9 mm découpée dans un carton ~1.5 mm, à 3.4 mm du bord arrière, centrée ; poser la caméra pieds repliés (dos sur le bord) et déplier à travers. Si ça frotte : agrandir `ouverture_x_arriere` / `ouverture_x_avant` (limites : paroi arrière -11.4, courbe avant 17.5–20.4) et/ou chanfreiner les bords.
- Conseil : imprimer d'abord seulement les ~12 mm du bas (outil « Couper » du slicer) pour tester l'ajustement.

## Historique
- 2026-11-22 : création (doigts 3.2 mm, écart 16.0) → révisé : écart 19.0 (mesure support 18.9), épaisseur 5.0, ouverture |y| ≤ 9.45 ; ajout du `.scad` + STL du corps.
- 2026-12-10 : déplacé dans `~/Workspace/perso/gopro11mini-mount`, passage à OpenSCAD snapshot, `git init` + README/LICENSE, publication sur GitHub.
- 2026-12-11 : pieds du dos démontés sur la caméra ; analyse de l'insertion (tube ouvert sur les côtés, pieds repliés puis dépliés par l'ouverture).
