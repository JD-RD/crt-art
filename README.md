# crt-art

Pièces d'art génératif **plein écran**, chacune dans un seul fichier HTML sans dépendance (pas de build, pas de CDN, marche hors-ligne) — seule exception : `visage-nb-crt.html` charge **p5.js 1.9.4 vendorisé** (`vendor/p5.min.js`, inclus dans le dépôt) — lancées dans Chromium kiosk sur un laptop Linux — et une variante pour **tube cathodique** (TV portable 5" noir et blanc, NTSC, alimentée en composite via un convertisseur HDMI→CVBS).

| LCD 16:9 (`index.html`) | TV CRT 5" (`noel-crt.html`) | Simulation tube |
|---|---|---|
| ![noel-crayon](docs/screenshots/noel-lcd.png) | ![noel-crt](docs/screenshots/noel-crt-640x480.png) | ![sim](docs/screenshots/noel-crt-sim.png) |

## Pièces

| fichier | rendu | cible |
|---|---|---|
| `index.html` | **noel-crayon** — scène de Noël minimale : sapin en zigzag tracé d'un seul trait continu, étoile à 5 branches (pentagramme), ligne de sol, flocons ; mine de graphite sur papier blanc, le trait se dessine seul en ~6,5 s puis « boile » à 8 i/s (tremblement de main) | écran LCD 16:9 |
| `noel-crt.html` | **noel-crt** — même dessin, calibré pour un CRT N&B : trait clair sur fond noir (craie), tout en luminance, cadré plein pot (marges ~40–58 px sur 640×480), trait ~2× plus épais, grain grossier, halo de phosphore, flocons plus gros et plus rares | TV CRT 4:3 via `tv.sh` |
| `visage-crt.html` | **visage-crt** — visage au trait de craie sur noir, sans contour de tête (le boîtier sert de tête) : yeux en anneaux + pupilles mobiles, sourcils, nez, bouche courbe ; clignements, regard en saccades, sourcils/sourire lents ; 8 i/s, luminance seule, cadré au-dessus du quart bas défaillant du tube | TV CRT 4:3 via `tv.sh` |
| `portrait-crt.html` | **portrait-crt** — portrait glam au trait de craie sur noir, d'après les portraits éditoriaux (yeux très maquillés) : crâne rasé pointillé, yeux en amande avec fard « aile » clair + paillettes + eyeliner, sourcils fins, lèvres pleines, épaules nues + clavicules, boucles d'oreilles, bokeh flou derrière ; poses déterministes (yeux fermés longs, regards latéraux, caméra, paupières basses), 8 i/s, luminance seule, sujet au-dessus du quart bas défaillant | TV CRT 4:3 via `tv.sh` |
| `cartoon-crt.html` | **cartoon-crt** — visage cartoon au trait gras sur noir, inspiré des télés anthropomorphes rétro : grands yeux blancs à pupilles noires + reflets, sourcils mobiles, grand sourire ligne ou rire ouvert (dents + langue), joues grises, éclats étoilés ; émotions (sourire, regards, rire, yeux fermés joyeux, clins d'œil, surprise « O », clignements) + rebond squash & stretch, 8 i/s, luminance seule | TV CRT 4:3 via `tv.sh` |
| `tv-crt.html` | **tv-crt** — la TV rétro anthropomorphe cartoon d'après la 2e illustration de référence : carte de fond claire, façade turquoise + flanc orange (aplats gris), antennes en V à boules, deux boutons ronds + grille haut-parleur, grand écran au visage espiègle (sourcils asymétriques, œil plissé, grand sourire à dents), bras droit noir avec gant crème pouce levé, bras gauche + main sur le flanc, jambes noires croisées + baskets ; rebond, antennes, pouce, clignements/clin d'œil/regard animés, 8 i/s, luminance seule | TV CRT 4:3 via `tv.sh` |
| `visage-nb-crt.html` | **visage-nb-crt** — **le visage seul**, noir et blanc pur, en **p5.js / Canvas 2D** (p5 1.9.4 vendorisé) : sourcils asymétriques, grand œil gauche ouvert (pupille + reflets), œil droit plissé, nez bulbeux cerclé, grand sourire à 4 grosses dents ; poses déterministes (suffisant, regards gauche/droite/haut, clin d'œil, grand sourire, rire yeux fermés `∩`, œil gauche fermé), clignements, rebond/tilt/respiration ; 640×480, **6 i/s par défaut** (`#fps=8` possible), aucun gris | TV CRT 4:3 via `tv.sh` |
| `plasma.html` | plasma fbm + domain warp | démo de charge GPU |
| `mire.html` | **mire de réglage TV** (statique, trait clair sur noir) : 4 cadres imbriqués à 2 / 6 / 12 / 20 % de marge, cercle r = 0.65 (aspect), croix au centre, barre de 8 niveaux de gris, repère triangle en haut / carré en bas | diagnostiquer sur le tube : surbalayage (cadres coupés) ou synchro (mire déchirée en diagonale) |

| visage-crt (640×480) | 4 états (ouvert / gauche / fermé / bas-gauche) |
|---|---|
| ![visage-crt](docs/screenshots/visage-crt-640x480.png) | ![visage-crt phases](docs/screenshots/visage-crt-phases.png) |

| portrait-crt (640×480) | 4 poses (caméra / fermé / droite / gauche) |
|---|---|
| ![portrait-crt](docs/screenshots/portrait-crt-640x480.png) | ![portrait-crt poses](docs/screenshots/portrait-crt-phases.png) |

| cartoon-crt (640×480) | 4 émotions (surprise / rire / clin d'œil / yeux fermés) |
|---|---|
| ![cartoon-crt](docs/screenshots/cartoon-crt-640x480.png) | ![cartoon-crt émotions](docs/screenshots/cartoon-crt-phases.png) |

| tv-crt (640×480) | 4 cases (perso / visage zoomé / clin d'œil / clignement) |
|---|---|
| ![tv-crt](docs/screenshots/tv-crt-640x480.png) | ![tv-crt phases](docs/screenshots/tv-crt-phases.png) |

| visage-nb-crt (640×480) | 6 états (base / clignement / clin d'œil / rire / œil plissé / grand sourire) |
|---|---|
| ![visage-nb-crt](docs/screenshots/visage-nb-crt-640x480.png) | ![visage-nb-crt états](docs/screenshots/visage-nb-crt-phases.png) |

## Démarrage rapide

```bash
./run.sh                # index.html (noel-crayon) en plein écran sur l'écran courant
./run.sh noel-crt.html  # variante CRT
./run.sh plasma.html    # autre pièce
./stop.sh               # ferme la fenêtre
```

Touches : `h` HUD on/off · `r` échelle de rendu (1 → 0.75 → 0.5 → 0.35) · `f` fullscreen · `q`/Échap quitter.
Fragments d'URL (acceptés par `run.sh`, entre guillemets à cause du `#`) : `#fps=24` cadence de dessin (défaut **8** i/s = le boil), `#scale=0.5` résolution de rendu, `#static` saute l'animation du tracé (captures).
`./run.sh --enable-logging=stderr --v=0` remonte les logs `CRT-ART ...` (renderer, résolution, fps toutes les 3 s).

### Mettre la pièce sur le second écran (bureau étendu, « Join displays »)

```bash
DISPLAY=:0 xrandr --query | grep connected         # relever la sortie externe (DP-1, HDMI-1…) et son offset +X+Y
./run.sh noel-crt.html --window-position=X,Y       # Chromium s'ouvre plein écran sur cette sortie (ex. 1366,0)
./tv.sh                                            # équivalent automatisé : règle le mode 640x480 puis positionne
./tv.sh --tv-only                                  # si la fenêtre s'ouvre sur le mauvais écran : éteint eDP-1
```
Sans script : lancer la pièce, glisser la fenêtre sur la TV, touche `f` (le plein écran suit l'écran où est la fenêtre).
Dans les réglages d'affichage, régler la résolution de la TV sur **640×480** (4:3 ; 1024×768 est aussi 4:3 et donne le même cadrage).

Prérequis : Chromium (testé 159) avec accéléré matériel via `--use-angle=gl --ignore-gpu-blocklist`, X11. Rien d'autre : ni Node, ni Python pour l'affichage.

## Fichiers

```
crt-art/
├── index.html          pièce noel-crayon (LCD 16:9)
├── noel-crt.html       variante CRT (luminance, 4:3, plein cadre)
├── visage-crt.html     visage animé au trait pour le tube (luminance, 4:3)
├── portrait-crt.html   portrait glam au trait (yeux maquillés, bokeh) pour le tube
├── cartoon-crt.html    visage cartoon au trait gras (émotions, rebond) pour le tube
├── tv-crt.html         la TV rétro anthropomorphe cartoon (pouce levé) pour le tube
├── visage-nb-crt.html  le visage seul noir et blanc en p5.js (clin d'œil, grandes dents) pour le tube
├── vendor/p5.min.js    p5.js 1.9.4 vendorisé (seule dépendance, locale/hors-ligne, pour visage-nb-crt)
├── plasma.html         démo plasma fbm
├── mire.html           mire de réglage CRT (cadres de marge, cercle, niveaux de gris)
├── run.sh              lanceur Chromium plein écran (profil dédié ~/.cache/crt-art-chromium)
├── stop.sh             ferme la fenêtre (pkill sur le profil dédié)
├── tv.sh               sortie TV : détecte l'écran externe, règle le mode 4:3, --tv-only, --restore
├── docs/screenshots/   captures de référence (LCD, 640×480 réel, simulation tube, visage + portrait + cartoon + tv + visage-nb + planches)
└── README.md
```

## Comment ça marche

### Moteur commun (dans chaque pièce)
- Un `<canvas>` WebGL2 plein cadre : un triangle unique + un fragment shader `#version 300 es`. Aucun import, aucune image, aucun son.
- Coordonnées normalisées par le plus petit côté : `uv = (gl_FragCoord.xy*2 - uRes) / min(uRes.x, uRes.y)`. Une unité = demi petit côté → **même cadrage sur n'importe quel écran**, aucune dimension codée en dur.
- HUD discret en bas à gauche (fps, taille réelle, renderer ANGLE, touches), et logs console préfixés `CRT-ART` (renderer, écran, fps).
- Shell JS commun : compilation de shader avec message d'erreur dans le HUD, `resize()` à chaque frame (l'app `--app` s'ouvre à ~1050×715 avant que `--start-fullscreen` ne s'applique), échelle de résolution interne pour les GPU modestes.

### noel-crayon : le trait
- **Scène = liste de segments** (sol 4, sapin 15 en boucle fermée, étoile 5 en pentagramme, soit 24) définis à la main en unités `[-aspect, aspect]×[-1, 1]`, longueur cumulée `s0` + longueur `ln` calculées par script.
- **Distance signée** : 24 appels `cutSeg` **déroulés** (pas de tableau indexé dynamiquement dans une boucle, voir Perf), chaîne de `min()`.
- **Tracé progressif** : `cutSeg` tronque chaque segment à `t = clamp((drawLen - s0)/ln, 0, 1)` et renvoie `1e9` si `t ≤ 0` ; `drawLen = clamp((t - DRAW_START) * DRAW_SPEED, 0, TOTAL)` — le crayon avance le long du tracé (sol → sapin → étoile).
- **Tremblement de main** (`boil`) : le point échantillonné est décalé par deux bruits figés à 8 images/s (`floor(t*8)/8`), amplitude ~0.013, plus une dérive lente — au-delà, la mine a une **largeur variable** (bruit de pression basse fréquence) et un bord irrégulier (`noise(p*130)`).
- **Matière** : `cov` = couverture anti-aliasée par `fwidth(d)` ; `tooth` = `fbm2(p*250)` module l'opacité (la mine n'appuie pas partout) ; halo léger ; papier = ivoire `(0.976, 0.969, 0.950)` avec grain doux et micro-vignette.
- **Flocons** : 2 couches de cellules hachées (seuil `hash > 0.86`), chute lente, balancement sinusoïdal, fondu aux bords de cellule pour éviter les apparitions brusques.

### noel-crt : les écarts pour le tube
| | LCD | CRT |
|---|---|---|
| fond / trait | papier blanc / graphite foncé | noir / clair (`vec4(vec3(lum),1)`, luminance seule) |
| cadrage | 1 unité = demi petit côté | `SCALE = 1.00` (plein cadre) + `p.y += 0.1575` : la boîte englobante du dessin (étoile +0.975 … sol −0.66, centre +0.1575) est recentrée sur l'axe de l'écran |
| sol | ±1.55 | ±1.08 (marges ~58 px sur 640) ; haut/bas : 50 / 40 px sur 480 |
| étoile | R 0.112 | R 0.145 |
| épaisseur | 0.0065·pression | 0.0145·pression |
| grain | `fbm2(p*250)` | `fbm2(p*95)` (pas de bruit HF, il aliaserait en NTSC) |
| flocons | seuil 0.86, rayons 0.011–0.024 | seuil 0.90, rayons 0.034–0.068 |
| halo | 14 % | 22 % (« phosphore ») |
| HUD | visible | caché au départ (`h`) |

### visage-crt : le visage
- **Géométrie** (coordonnées normalisées par le petit côté, comme les autres pièces) : yeux = anneaux elliptiques (`rx 0.215`, `ry 0.195`) centrés à `(±0.48, 0.18)` ; pupilles = disques pleins `r 0.062` décalés par `uGaze` ; sourcils = courbes `y = ym + k·(x/hw)²` à `y≈0.555` ; nez = deux segments ; bouche = courbe sourire à `y≈-0.34`, demi-largeur `0.34`. Aucun contour de tête : le boîtier Curtis fait la tête.
- **Visage dans la zone saine** : contenu dans `y ∈ [-0.37, +0.62]` → marges ~21 % sur les côtés, 19 % en haut et **32 % en bas** : tout reste au-dessus du quart bas du tube (y < -0.5), là où la barre d'hum déforme l'image de la TV Curtis.
- **Animation en JS, déterministe en fonction de `t`** (mêmes enchaînements à chaque lancement ; `#t=7.0` fige l'instant) : clignements 0,20–0,25 s tirés toutes les 2,6–5,8 s avec double clignement occasionnel ; regard en saccades (cible toutes ~1,1–3,3 s, déplacement 0,17 s, positions centre / gauche / droite / haut / diagonales / bas) ; sourcils levés quand le regard monte + balancement lent asymétrique ; sourire qui oscille lentement ~0,017–0,056 ; bouche qui respire de ±0,005.
- **Clignement franc** : `uBlink` est binaire (0/1) et le shader choisit le champ de distance correspondant (anneau ouvert ou courbe de paupière fermée) — pas de mélange de SDF, donc pas de trait brouillé à mi-course. Durée > 1/8 s → au moins une frame fermée à 8 i/s.
- **Matière** : même craie que `noel-crt` — pression variable (`noise(p*7)`), grain grossier 1 octave (`noise(p*95)`), halo de phosphore 22 %, boil 8 i/s par bruit figé. Fond quasi noir + léger bruit, tout en luminance (`vec4(vec3(lum),1)`).
- **Clés / hash** : `h` HUD (caché au départ), `r` échelle, `f` plein écran, `q` quitter ; `#fps=24`, `#scale=0.5`, `#t=12.5` (fige le temps), `#debug` (trace `t`, `blink`, `gaze` dans la console, préfixe `CRT-ART`).
- **CPU** : même budget que `noel-crt` — mesuré sur onzep écran allumé à 1366×768, 8 i/s : **12,2 %** CPU (noel-crt 12,4 % dans la même mesure), GPU à 350 MHz l'essentiel du temps. `#fps=` reste la soupape de fluidité, `r` celle de résolution.

### portrait-crt : le portrait
- **Inspiration** : les portraits éditoriaux fournis par JD (gros plan, crâne rasé ou cheveux très courts, maquillage des yeux spectaculaire vert/glitter, lèvres pleines, épaules nues, boucles d'oreilles, bokeh nocturne). Sur le tube N&B, le vert ne peut pas sortir en couleur : il devient un **fard clair en aile** autour des yeux + quelques **paillettes** (points clairs), et le bokeh des **disques flous** en arrière-plan.
- **Géométrie du sujet** (repère normalisé `uv`, puis `q` = repère visage avec léger balancement autour du cou) : tête = ovale `(0, 0.31)`, rayons `(0.415, 0.555)` ; yeux à `(±0.21, 0.345)`, demi-largeur `0.105`, paupières = courbes `y = ym + k·u²` dont l'ouverture varie avec `uOpen` (`yTop = 0.010 + 0.062·uOpen`, `yBot = 0.005 + 0.040·uOpen`), paupière inférieure masquée quand l'œil se ferme ; iris = anneau clair `r 0.030↔0.0115` découpé par l'ouverture, décalé par `uGaze` ; fard en aile = ellipse sur la paupière + capsule effilée vers la tempe + smudge inférieur ; sourcils = courbes fines à `y≈0.505` ; nez = arête en 2 segments + crochet de pointe ; lèvres = lentille remplie (`demi-largeur 0.148`) barrée d'une fente sombre, reflet sur la lèvre inférieure, légère inclinaison (lippe) ; oreilles en arcs + une boucle ronde `r 0.040` par côté ; cou/trapèzes/épaules nues en segments (`±0.90, -0.452` au plus bas) + clavicules fines.
- **Crâne rasé** : pointillé régulier en grille `q*22` (points jitterés ~4–5 px) limité au capuchon au-dessus de la ligne de cheveux `0.595 + 0.06·(x/0.40)²`, densité croissante vers le sommet.
- **Bokeh** : 10 disques doux définis à la main autour de la tête (tailles 0.055–0.17), dérive lente + scintillement sinusoïdal, masqués derrière la silhouette du sujet (tête + cou + épaules) et atténués (×0.70) pour rester un décor.
- **Animation déterministe** (9 poses tirées par `h1`, tenue 1,0–2,8 s, transition 0,34 s en easeInOut) : regard caméra, yeux fermés + sourire retenu (poses longues 1,3–2,8 s, comme sur les photos), regards latéraux `gx ±0.054–0.058`, regard bas, paupières mi-baissées (`uOpen 0.42`) ; la tête balance très légèrement (rotation ±0.014 rad autour de `(0,-0.28)`, bob ±0.005) ; sourcils et sourire varient lentement, la bouche respire de ±0.004.
- **Cadrage sûr** : sujet mesuré sur les captures 640×480 à `x 99–539`, `y 28–356` → marges ~15 % sur les côtés, 6 % en haut, 26 % sous les épaules ; tout reste au-dessus de `y = 360` (début du quart bas défaillant du tube).
- **Clés / hash** : `h` HUD (caché), `r` échelle, `f` plein écran, `q` quitter ; `#fps=24`, `#scale=0.5`, `#t=9.0` (fige le temps), `#debug` (trace `t`, `open`, `gaze`, `smile` dans la console, préfixe `CRT-ART`).
- **CPU** : **10,2 %** mesuré sur onzep écran allumé à 1366×768, 8 i/s (même mesure : visage-crt 12,2 %, noel-crt 12,4 %), GPU à 350 MHz le plus souvent.

### cartoon-crt : le visage cartoon
- **Inspiration** : les télés anthropomorphes rétro fournies par JD (télés cartoon qui courent, font coucou, pouce levé : écran avec grand sourire, grands yeux, joues, antennes et membres). Ici la vraie TV Curtis est le corps/la tête : on ne dessine que le **visage cartoon sur l'écran**, en trait gras clair sur noir (luminance seule, le fond noir remplace les couleurs vives des illustrations).
- **Yeux** : blancs = ellipses pleines `rx 0.235`, `ry 0.28·uOpen` (minimum 0.014 : le blanc s'écrase en barre au clignement), centrées à `(±0.42, 0.28)` ; pupille noire `r 0.115` creusée dans le blanc et décalée par `uGaze` (jusqu'à ±0.075 en x, 0.055 en y) ; deux reflets blancs `r 0.038` et `r 0.018` dans la pupille ; yeux fermés joyeux = arcs épais `∩` (`hw 0.21`, flèche 0.095) qui remplacent le blanc (`uHappyL/R`).
- **Sourcils** : courbes épaisses `cx ±0.42`, `hw 0.22`, base `y≈0.70`, flèche −0.052/−0.055 (droit légèrement plus haut et plus arqué), levée `uBrowL/R` ; petite asymétrie lente côté JS (`±0.003`).
- **Bouche** : courbe de base `y = yM + K·u²` (`yM = −0.16`, coins levés `K = uSmile`) et lèvre inférieure `y = yM − D + (K + D)·u²` avec `D = 0.22·uMouthOpen` : de la simple ligne sourire au grand rire ouvert ; intérieur noir, **dents** = bande claire sous la lèvre haute si la bouche est profonde et large, **langue** = ellipse grise au fond (`rx 0.185`, `ry 0.082`) ; largeur `uMouthW` de 0.12 (bouche « O » de surprise) à 0.39 (rire) ; léger déhanché `0.008·u` (coin droit un peu plus haut). Contours dans le même trait gras que les sourcils.
- **Joues** : ellipses grises pleines `(±0.67, −0.06)` `r (0.115, 0.070)`, opacité `uBlush` (0,18 en surprise → 1 au rire), bord net.
- **Éclats** : deux étoiles à 4 branches (astéroïdes) à `(0.94, 0.60)` `r 0.09` et `(−0.98, 0.42)` `r 0.065`, scintillement sinusoïdal, opacité `uSpark`.
- **Rebond cartoon** (dans le shader, amplitude modulée par `uBounce`) : squash & stretch ±1.6 % à 6 rad/s + dandinement `±0.013 rad` + bob `±0.012` autour de `(0, 0.06)` ; visage descendu de 0.015 pour équilibrer le cadre.
- **Émotions** (9 gabarits tirés par `h1`, tenue 0,55–1,9 s, transition rapide 0,14 s) : `sourire`, `gauche`, `droite`, `haut`, `rire` (yeux `∩`, bouche 0.90/0.39, rebond max, éclats), `ferme` (yeux `∩` + sourire), `clinD`, `clinG` (un œil en arc, l'autre ouvert), `surprise` (yeux ronds, sourcils hauts, bouche « O » 0.12). Clignements rapides (0,19–0,24 s, toutes les 2,2–4,6 s) appliqués seulement quand les yeux sont ouverts et la bouche non grande.
- **Matière** : trait gras ~11 px sur 640×480 (`w ≈ 0,0235` unité), pression et grain réduits par rapport aux pièces craie (`grainL 0.90–1.0`, aplats `0.985–1.0`) pour des blancs propres de cartoon ; halo 9 % ; boil 8 i/s conservé ; tout en luminance.
- **Cadrage sûr** mesuré sur les captures 640×480 : sourire x 160–480, y 71–292 ; surprise y 49–335 ; rire x 75–508, y 55–332 ; tout reste au-dessus de `y = 360` (quart bas défaillant), marges ≥ ~10 % en haut et sur les côtés.
- **Clés / hash** : `h` HUD (caché), `r` échelle, `f` plein écran, `q` quitter ; `#fps=12`, `#scale=0.5`, `#t=15.2` (fige le temps — rire), `#debug` (trace `eL/eR`, arcs joyeux, regard, bouche, rebond, clignements).
- **CPU** : **12,6 %** mesuré sur onzep écran allumé à 1366×768, 8 i/s (visage-crt 12,2 %, noel-crt 12,4 %, portrait-crt 10,2 %), GPU à 350 MHz le plus souvent.

### tv-crt : la TV anthropomorphe
- **Inspiration** : la 2e image de référence de JD (télé rétro cartoon bleu-jaune sur fond rose, pouce levé, grandes chaussures, filigrane ignoré). Version « carte illustrée » sur le tube, en luminance seule : le fond rose devient une **carte grise claire** à coins arrondis (dans la zone saine, au-dessus du quart bas défaillant) ; les aplats couleur deviennent des **niveaux de gris** avec contours noirs épais : turquoise = gris foncé (`0.25`), orange = gris clair (`0.58`), crème/Blanc = quasi blanc (`0.93`), grille rouge = gris moyen (`0.44`), contours/membres = noir (`0.015`), carte = gris clair (`0.50`).
- **Composition** : carte `centre (0, 0.20)`, demi-taille `(1.12, 0.64)`, rayon `0.11` (x 51–589, y 38–346 px sur 640×480). Personnage dessiné dans un repère propre réduit à 0.88 autour de `(0, 0.20)` (donc carte 2.24×1.28 → personnage ~65 % de la largeur et ~82 % de la hauteur de la carte, comme la référence).
- **TV** : flanc orange `(-0.085, 0.33)` demi `(0.54, 0.295)` derrière la façade turquoise `(-0.06, 0.355)` demi `(0.52, 0.275)` ; antennes en V (tiges noires depuis `±0.045, 0.60` vers `(-0.36 / +0.38, 0.745)`, boules orange `r 0.038`, dôme orange central `r 0.095` derrière le haut) ; boutons ronds crème `r 0.075` à `(-0.37, 0.53)` et `(-0.37, 0.385)` avec fentes noires ; grille haut-parleur `(-0.36, 0.205)` demi `(0.105, 0.085)` avec 4 barres noires ; écran cadre noir `(0.155, 0.36)` demi `(0.265, 0.225)`, intérieur orange demi `(0.232, 0.192)`.
- **Visage à l'écran** (coordonnées dans l'écran) : yeux à `(0.085, 0.428)` `r (0.048, 0.061)` et `(0.228, 0.430)` `r (0.047, 0.050)` (droit plus plissé), pupilles noires `r 0.026 / 0.022` avec reflet crème `r 0.008`, contour noir ; sourcils noirs asymétriques (gauche court et haut `y 0.505`, droit long et bas `y 0.498`) ; nez = petit ovale orange `r (0.023, 0.019)` cerclé de noir à `(0.158, 0.386)` ; grand sourire ouvert en lentille noire (`yM 0.318`, demi-largeur `0.132`, coins levés `0.032`, profondeur `0.085·grin`) avec **dents crème** en bande sous la lèvre haute, séparées par deux fentes noires.
- **Membres** : bras droit noir en 2 segments jusqu'au gant `(0.80, 0.56)` + pivot ; gant crème = poing arrondi `(0.108, 0.088)` + pouce capsule `(0.005, 0.045)→(0.030, 0.155)` `r 0.040`, plis noirs des doigts ; bras gauche noir en 4 segments qui boucle derrière la coque jusqu'à la main gauche crème `(-0.625, 0.12)` sur le coin du boîtier (2 plis de doigts) ; jambes noires en X de `(±0.10–0.14, 0.06)` à `(±0.24, -0.25)` ; baskets crème `(±0.29, -0.305)` demi `(0.115, 0.056)` inclinées ±0.20 rad avec semelle noire et 2 plis de lacets.
- **Animation** (shader, `t` seul ; pas d'uniformes animés) : rebond global `bob ±0.012`, inclinaison `±0.011 rad`, squash ±1 % pivot aux pieds ; antennes qui balancent `±0.035 rad` ; gant droit qui oscille `±0.055+0.020 rad` avec son bras ; clignements périodiques (fermeture ~0,22 s toutes les 3,6 s) ; clin d'œil périodique (œil droit en arc ~0,33 s toutes les 6,8 s) ; pupilles qui balaient doucement ; sourcils qui liftent ; `grin` qui oscille (0,55–1,0) et grossit au clin d'œil.
- **Matière** : aplats plats + contours noirs, boil 8 i/s `0.006`, grain global léger (4 %), carte légèrement texturée (1,5 %). Tout en luminance, pas de halo (le tube en ajoute).
- **Clés / hash** : `h` HUD, `r` échelle, `f` plein écran, `q` quitter ; `#fps=12`, `#scale=0.5`, `#t=9.7` (clin d'œil), `#t=6.5` (clignement), `#debug` (trace `t` au démarrage).
- **CPU** : **11,9 %** mesuré sur onzep écran allumé à 1366×768, 8 i/s (visage 12,2, noel 12,4, portrait 10,2, cartoon 12,6), GPU 350 MHz le plus souvent.

### visage-nb-crt : le visage seul en noir et blanc (p5.js)
- **Demande JD** : « Garde seulement le visage noir et blanc. Tu peux changer le style et ou utiliser p5.js au besoin » → on abandonne la TV, la carte et les membres : il ne reste que le **visage**, en **noir et blanc strict** ; style refait en **p5.js 1.9.4 / Canvas 2D** (bibliothèque vendorisée dans `vendor/p5.min.js`, 1,03 Mo, chargée en local : aucune dépendance réseau).
- **Rendu** : canvas fixe **640×480** (la résolution du tube), centré/agrandi en CSS (plein cadre sur la TV 4:3, barres noires sur écran 16:9) ; fond noir, uniquement `#fff` et `#000` (aucun gris, seuls les bords anti-aliasés le sont) ; p5 en mode global mais `noLoop()` + `redraw()` piloté par `setTimeout` (pas de rAF 60 Hz) ; `pixelDensity(1)`.
- **Géométrie** (pixels virtuels 640×480, repère local du visage centré à `(320, 204 + bob)` puis rotation `tilt` et `scale(breath)`) :
  - **Yeux** : gauche `(-98, -44)` `rx 58 ry 68`, pupille noire `r 31` + 2 reflets blancs `r 0.33·pr / 0.15·pr` ; droit `(100, -42)` `rx 53 ry 52`, pupille `r 27`, **paupière noire** (hood) qui coupe le haut du blanc selon `squint` (0,24–0,82) → œil plissé ; paupières fermées = arc blanc `∩` de 10 px du même gabarit. Pupilles/reflets restent toujours dans l'ellipse du blanc (pas de clip).
  - **Sourcils** : courbes de Bézier blanches 13 px ; gauche court et arqué haut `(-160,-122)→(-26,-114)` (contrôles `-152/-148`) ; droit plus long, plus bas, incliné vers l'extérieur `(20,-106)→(174,-118)` (contrôles `-132/-136`) ; levée animée `browL/browR`.
  - **Nez** : blob bulbeux type pomme de terre, `r≈30` (60×60 px), noir rempli + contour blanc 8 px + reflet courbe blanc, centré `(2, 20)` dans le repère visage (≈ `322, 224`).
  - **Bouche** : grand sourire ouvert en lentille (coins `(-190,40)` / `(192,32)`, coin droit plus haut = rictus), courbe haute `(-95,78)(95,74)`, bas `yb = 72 + 54·grin` (profondeur 72–126 px), rempli noir, contour blanc 7,5 px. **4 grosses dents** blanches `roundRect` (largeur 66 px, fente 12 px, coins `r 16`, bas `59 + 54·grin + [0,3,1,-2]`), **détachées du contour par un liseré noir** via un chemin de découpe intérieur rentré (coins +26/+16, contrôles hauts `88/84`, bas `B-14`).
- **Expression** : rictus suffisant/espiègle — sourcils asymétriques, œil droit plissé, nez bulbeux, grand dentier ; 9 poses déterministes : `suffisant` (base), `gauche`, `droite`, `haut`, `clin` (œil droit fermé en arc + sourcil droit levé + sourire max), `grandSourire`, `suffisant2` (œil très plissé, sourire réduit), `rire` (deux yeux `∩` + dents), `oeilFerme` (œil gauche fermé) ; **cycle de 9** mélangé par `h1` (chaque émotion revient à coup sûr, `clin` placé tôt dans le 1er cycle), tenue 0,55–1,3 s, transition 0,13 s easeInOut.
- **Clignements** : 0,21–0,26 s toutes les 2,4–4,6 s, appliqués seulement quand les deux yeux sont ouverts (arcs `∩`).
- **Micro-animation** : bob `±4 + 1,5` px, tilt `±0,012 rad`, respiration `±0,7 %`, regard qui dérive (`±2,5 / ±1,8` px), sourcils qui frémissent, clignement d'œil (`squint + 0,06 sin`), sourire qui pulse (`±0,035`), nez décalé de `1,5 px` sur une phase différée.
- **Cadrage sûr mesuré** (captures 640×480) : x 124–518, y 38–333 selon les poses → tout au-dessus du quart bas défaillant (`y < 360`), marges ≥ ~19 % sur les côtés, ≥ ~8 % en haut, ≥ ~27 px en bas.
- **Clés / hash** : `h` HUD (caché), `f` plein écran, `q`/Échap quitter (pas de `r`/`#scale` : résolution fixe 640×480) ; `#fps=8` (défaut **6**), `#t=9.7` fige le temps (`#t=0.5` base, `#t=2.3` clignement, `#t=3.2` clin d'œil, `#t=4.6` rire, `#t=6.5` suffisant2, `#t=7.5` grand sourire), `#debug` (trace pose, fermetures, clignements, fps).
- **CPU** (onzep, 1366×768, écran allumé, même mesure que les autres pièces) : à **6 i/s par défaut = 14,2 %** ; 8 i/s = 18,0 % ; 5 i/s = 11,4 % ; gelé `#t` (redraw 4/s) = 9,6 % ; page statique = 1,1 % ; canvas p5 minimal 8 i/s = 13,5 % → sur ce portable le **Canvas 2D coûte plus cher que WebGL2** (~13 % de base à 8 i/s, le présent/redraw domine) ; d'où la cadence par défaut **6 i/s** pour rester proche du budget ~12 % des pièces WebGL ; `#fps=8` si on préfère 8 i/s. GPU 350 MHz quasi tout le temps.

### Perf (HD Graphics 4000, Ivy Bridge)
- Version SDF à tableaux (`SEG[24]` lus dynamiquement dans une boucle) : **36 fps**. Réécrite en 24 appels `cutSeg` déroulés + bruits à 1–2 octaves : **59,9 fps**. Sur i965/Mesa, l'indexation dynamique d'un tableau `const` dans une boucle coûte cher.
- **Budget ventilo (2026-12-25)** — mesure CPU = somme `utime+stime` de tous les processus Chromium du profil / temps écoulé, **écran allumé** (DPMS off = plus de composite → chiffres faussement bas) :

| cadence | 640×480 (noel-crt) | note |
|---|---|---|
| 60 i/s (ancien : rAF continu) | 28,5 % CPU, GPU à 1050 MHz (max) | fan qui monte |
| 24 i/s (timer) | 33 % | |
| 12 i/s | 17,6 % | |
| **8 i/s (défaut actuel)** | **11,5 %**, GPU reste à 350 MHz | = cadence du boil |
| 2 i/s | 3,1 % | |

  - Le coût est **par frame, pas par pixel** : 24 i/s à 224×168 = 34,2 % ≈ 24 i/s à 640×480 = 32,9 %. Réduire la résolution n'aide pas → `DEFAULT_SCALE` remis à 1.0.
  - La boucle rAF à 60 Hz coûte ~11 % de CPU **même sans rien dessiner** (BeginFrame + compositeur à chaque vsync) → boucle `setTimeout` au rythme voulu.
  - Gain total : 28,5 % → 11,5 % à 640×480 (`index.html` à 1366×768 : 12,5 %). Grain `fbm2` → 1 octave de `noise` (moins de hash/pixel), `rot()` retiré.
  - Le GPU reste à sa fréquence mini (350 MHz) au lieu de 1050 MHz (max) → la chauffe s'effondre. Mesuré sur onzep (HD 4000) ; jd-mint (HD 5000, même génération) profite du même gain puisque tout le coût est dans Chromium, pas dans les shaders.
- `r` reste la soupape si une pièce plus lourde sature ; `#fps=` pour remonter la cadence (24 ou 30 i/s) si on veut plus fluide au prix du CPU.

## Chaîne TV CRT

```
onzep (MacBookAir5,1 : pas de port HDMI, sortie vidéo = Thunderbolt en mini-DP)
  ─ adaptateur mini-DP → HDMI ─→ [H2O HDMI to CVBS Auto Scaler]
                                   HDMI INPUT · DC 15 V · curseur PAL/NTSC · bouton ZOOM
                                   CVBS OUT (RCA jaune) + L/R (RCA blanc/rouge)
  ─ câble RCA jaune ───────────→ [Curtis RT068K] VIDEO IN (RCA jaune femelle)
                                   5" noir & blanc, NTSC/M, DC 12 V, < 15 W
                                   ANT + EARPHONE (mini-jack 3.5) · AUDIO (RCA blanche)
                                   réglages V-HOLD · CONT. · BRIGHT
```

- Mettre le **curseur du convertisseur sur NTSC** (la TV est NTSC/M).
- TV : sélecteur de face sur **TV** (pas RADIO), entrée **VIDEO** ; l'AUDIO (RCA blanche) ne sert pas, l'art est muet.
- **ZOOM** (boîtier) : cadrage/aspect 4:3↔16:9 si l'image est étirée. **V-HOLD** si elle roule, **CONT./BRIGHT** si elle est pale.
- Sortie externe d'onzep : le driver DRM expose `DP-1`/`DP-2` (Thunderbolt) et des connecteurs fantômes `HDMI-A-1/2`, `VGA-1` — aucun port HDMI physique sur ce MacBook Air.

### `tv.sh`
```bash
./tv.sh                 # sortie externe en 640x480 (4:3 carré, NTSC-friendly) + noel-crt.html, bureau étendu
./tv.sh --tv-only       # éteint eDP-1, l'externe devient primaire : le sketch remplit tout
./tv.sh --restore       # remet l'écran interne seul (eDP-1 --auto --primary, externe --off)
./tv.sh plasma.html     # une autre pièce sur la TV
./tv.sh --mode 720x480  # autre mode demandé à la sortie externe
```
`tv.sh` cherche la sortie connectée parmi `DP-1 DP-2 HDMI-1 HDMI-2 HDMI-A-1 HDMI-A-2 VGA-1`, règle le mode demandé (`cvt` + `--newmode/--addmode` s'il est absent), calcule l'offset `+X+Y` de la sortie pour `--window-position`, puis lance `run.sh`. Sans écran externe connecté : il affiche la checklist de câblage et sort en 1.

> **État** : la détection « aucun écran externe » et `--restore` sont testés ; la branche avec le boîtier branché reste **à valider au premier câblage** (aucun écran externe présent lors de l'écriture).

### Dépannage TV
| symptôme | piste |
|---|---|
| écran de neige, pas de dessin | TV pas sur l'entrée VIDEO, ou RCA jaune sur la mauvaise prise, ou convertisseur non alimenté |
| image qui défile verticalement / ne tient pas | **V-HOLD** |
| **déchirure diagonale** : moitié haute = image, moitié basse = bande grise/bleue ; sapin coupé en bas | verrouillage vertical : **V-HOLD** à l'arrière (tourner très lentement, par petits coups) ; vérifier que le curseur du boîtier est bien sur **NTSC** (PAL 50 Hz sur un téléviseur NTSC = défilement/déchirure) ; essayer **640×480** au lieu de 1024×768 |
| image étirée ou bords mangés | **ZOOM** du boîtier, ou vérifier le mode envoyé (`--mode 640x480`) |
| image nette mais trop sombre / trop pale | **BRIGHT**, **CONT.** sur la TV ; `lum` dans le shader (actuellement `ink * 0.92`, fond 0.010) |
| fond blanc éblouissant, bande blanche horizontale, le dessin se perd | c'est le sketch LCD (`index.html`, papier blanc) qui est envoyé au tube : lancer **`noel-crt.html`** (inversé, luminance) et baisser **BRIGHT** |
| bande/zone bleue ou cyan qui apparaît là où il devrait y avoir du noir | écran bleu de la TV (perte de verrouillage) : régler **V-HOLD** / vérifier **NTSC** ; disparaît quand l'image accroche |
| image qui tremble / lignes qui grésillent | le `boil` à 8 i/s + grain : réduire l'amplitude (0.011) ou `grain` si c'est gênant sur le tube |
| `tv.sh` ne trouve aucune sortie | `DISPLAY=:0 xrandr --query` : `DP-1` doit passer `connected` quand l'adaptateur mini-DP est branché |
| des traits du dessin manquent dans le **bas** du tube (étage inférieur, tronc) | lancer **`mire.html`** pour distinguer : cadres 2 %/6 % coupés en bas = **surbalayage** (tube qui coupe le bas du cadre) → réduire `SCALE` et remonter le dessin ; mire coupée par une **diagonale** = synchro verticale (V-HOLD, NTSC, 60 Hz) |

## Vérifié (onzep, Linux Mint 22.2, 2026-12-25)

- **visage-nb-crt** : `p5.js 1.9.4 (Canvas 2D)`, canvas 640×480, 6,0 i/s par défaut (mesuré `#debug`), aucune erreur JS ; poses et clignements confirmés en live (`#debug` : droite 1,25 s, clignement 2,25 s, clin 3,00–3,50 s, rire 4,25 s, œil fermé 5,25 s, suffisant2 6,13 s, grand sourire 7,25 s, clignements 6,13 / 10,38 / 12,88 / 16,01 / 19,01 s) ; 6 états capturés et relus (base, clignement, clin d'œil, rire, œil très plissé, grand sourire) + zoom œil gauche fermé ; 3 retouches vérifiées en vision : dents séparées du contour par un liseré noir et fentes nettes, œil droit plus franchement plissé, dentier agrandi — rendu final « très lisible, expressif, drôle et suffisamment espiègle » ; cadrage mesuré 640×480 : x 124–518, y 38–333, tout au-dessus du quart bas ; CPU 14,2 % à 6 i/s (18,0 % à 8 i/s, 11,4 % à 5 i/s, 9,6 % gelé), GPU 350 MHz quasi tout le temps. **Pas encore passé sur la TV Curtis.**
- **tv-crt** : rendu WebGL2 accéléré (`ANGLE ... HD Graphics 4000`, OpenGL 4.2), 8,0 i/s à 1366×768 ; captures 640×480 de la carte : x 51–588, y 38–345 (carte à coins arrondis, tout au-dessus du quart bas) ; lecture confirmée (télé rétro + antennes + écran/visage + boutons + grille + pouce levé + bras gauche + jambes croisées + baskets) ; états yeux ouverts / clignement / clin d'œil vérifiés sur zooms (`#t=6.5`, `#t=9.7`) ; CPU 11,9 % (8 i/s, 1366×768, écran allumé), GPU 350 MHz le plus souvent. **Pas encore passé sur la TV Curtis.**
- **cartoon-crt** : rendu WebGL2 accéléré (`ANGLE ... HD Graphics 4000`, OpenGL 4.2), 8,0 i/s à 1366×768 ; émotions et transitions confirmées en live via `#debug` (sourire, clin d'œil, surprise, yeux fermés `∩`, rire 0.90/0.39 à t≈14,9–16,1, clignements 2,13/2,26, 5,75/5,88, 10,13/10,26…) ; 5 états capturés et relus (sourire, surprise « O », yeux fermés, clin d'œil, rire dents + langue + étoiles) ; cadrage mesuré 640×480 : sourire x 160–480 / y 71–292, surprise y 49–335, rire x 75–508 / y 55–332, au-dessus du quart bas ; CPU 12,6 % (8 i/s, 1366×768, écran allumé), GPU 350 MHz le plus souvent. **Pas encore passé sur la TV Curtis.**
- **portrait-crt** : rendu WebGL2 accéléré (`ANGLE ... HD Graphics 4000`, OpenGL 4.2), 8,0 i/s à 1366×768 ; poses et transitions confirmées en live via `#debug` (caméra → côté droit → côté gauche → fermé 2,5 s → côté gauche → bas → fermé) ; 4 poses capturées et relues (caméra, yeux fermés sourire retenu, regards droite/gauche — le regard latéral est net sur les gros plans des yeux) ; cadrage mesuré 640×480 : x 99–539, y 28–356, tout au-dessus du quart bas ; CPU 10,2 % (8 i/s, 1366×768, écran allumé), GPU 350 MHz la plupart du temps. **Pas encore passé sur la TV Curtis.**
- **visage-crt** : rendu WebGL2 accéléré (`ANGLE ... HD Graphics 4000`, OpenGL 4.2), 8,0 i/s à 1366×768 ; capture live 12 s : clignements confirmés aux frames fermées (`#debug` : t=1,63/1,76, 5,38/5,51, 9,01, 9,51, 13,88/14,01), saccades du regard mesurées sur les captures (±17 à ±25 px sur 640×480), 4 états (ouvert / gauche / fermé / bas-gauche) relus lisibles sur la planche `visage-crt-phases.png` ; cadrage mesuré sur les captures 640×480 (rendu live 1366×768 recadré au centre 4:3 puis réduit 0,625) : x 141–496, y 92–327 (soit marges 21 % / 19 % haut / 32 % bas), tout au-dessus du quart bas. CPU 12,2 % (8 i/s, 1366×768, écran allumé) ; GPU 350 MHz la plupart du temps. Profil `#debug` et `#t=` ajoutés pour les captures. **Pas encore passé sur la TV Curtis** (à voir au prochain câblage : le visage devrait éviter la zone déformée en bas).
- Chromium 159 en `--app=file://… --start-fullscreen` + `--use-angle=gl --ignore-gpu-blocklist` → `ANGLE (Intel, Mesa Intel(R) HD Graphics 4000 (IVB GT2), OpenGL 4.2)`. Sans `--use-angle=gl`, le rendu retombe sur SwiftShader (logiciel).
- Plein écran 1366×768 confirmé par `xwininfo` (0,0 / 1366×768 / IsViewable) ; 59,9 fps stables.
- Variante CRT testée dans le vrai mode 4:3 : eDP-1 passé en `640x480` (`xrandr`), plein écran, 59,9 fps, capture `ffmpeg -f x11grab -video_size 640x480`, puis `./tv.sh --restore`. Cadrage mesuré sur la capture : dessin de y=50 à y=439 (marges haut/bas 50/40 px), sol de x=58 à x=582 (marges ~58 px) — recentré et plein cadre.
- Cadrage CRT v2 : la scène était centrée sur l'origine alors que sa boîte englobante va de −0.66 à +0.975 (centre +0.1575) → le bas de l'écran restait vide (~21 %) ; corrigé par `p.y += 0.1575` (attention au signe : `p = uv + 0.1575` déplace le dessin vers le bas) et `SCALE` 0.84 → 1.00 avec sol raccourci ±1.30 → ±1.08 (sinon les bouts du sol sortaient du cadre).
- `tv.sh` essayé sur jd-mint en **Join displays** : détecte `HDMI-1`, règle 640×480 @ 1440,0, lance `noel-crt.html` → dessin complet à la TV (étoile, 3 étages, tronc, ligne de sol). La « bande diagonale » gris-beige des photos est un **reflet de lumière ambiante sur la vitre** (translucide, les traits cyan restent visibles au travers, ne suit pas la géométrie du dessin) — mais la mire (ci-dessous) révèle en plus un vrai défaut dans le quart bas de l'image.
- `libva error: … iHD_drv_video.so init failed` au lancement = sonde VA-API de Chromium sur un GPU i965, sans effet ; `--disable-accelerated-video-decode` (dans run.sh) la fait taire (vérifié : 0 ligne libva, renderer ANGLE inchangé).
- **Bouton ZOOM du boîtier H2O** : chaque appui change le cadrage de sortie (modes type 4:3 / 16:9 letterbox / zoom-crop). Un seul mode convient pour une TV 4:3 alimentée en 640×480 : celui où, **mire affichée**, le cercle est **rond**, les 4 cadres sont visibles et il n'y a pas de bandes noires. Sert aussi de test : un cercle ovale = étirement, cadres coupés = recadrage/zoom.
- **Diagnostic confirmé : barre d'hum (hum bar)** sur la TV Curtis. La bande claire **monte et descend lentement toute seule** et ondule les lignes ; V-HOLD réglé au centre = image stable sauf le bas (tourner V-HOLD à gauche/droite fait défiler les lignes, donc la synchro est saine). C'est une ondulation 50/60 Hz (ripple d'alimentation ou boucle de masse sur la vidéo composite), pas un réglage de la TV. Tests à faire dans l'ordre : (a) faire tourner le MacBook **sur batterie** (débrancher son chargeur) — boucle de masse terre → HDMI → boîtier → cinch → TV → 12 V ; (b) alimenter la TV par une **autre source 12 V** (batterie / bloc régulé ≥ 1 A) ; (c) regrouper toutes les alims sur la même multiprise ; (d) autre alim 15 V pour le boîtier. Si rien ne change, condos de filtrage du TV à remplacer.

- Mire sur la **TV Curtis** (jd-mint, HDMI-1 en 640×480, Join displays) : les 4 cadres (20/12/6/2 %) et le cercle sont visibles en haut et sur les côtés, cercle ~rond → **pas de surbalayage notable, aspect correct**. Le quart bas est déformé par la barre d'hum (voir ci-dessus) : bas des cadres, carré marqueur et barre des 8 gris illisibles quand la barre passe.
- Le « reflet » gris-beige vu sur les photos de `noel-crt` était bien un reflet de lumière ambiante sur la vitre (translucide, traits visibles au travers) — mais la mire montre qu'il y a **aussi** un vrai défaut en bas de l'image ; ne pas confondre les deux.
- Simulation CRT (sous-échantillonnage 320×240 + flou, bloom, lignes de balayage, bruit) : sapin, étoile, sol lisibles ; flocons partiellement (les plus faibles se noient dans le bruit).
- Pièges rencontrés : dalle éteinte (DPMS off) ⇒ Chromium throttle `requestAnimationFrame` à ~1 fps (mesurer uniquement écran allumé) ; `ffmpeg x11grab` incruste le pointeur sauf `-draw_mouse 0` ; `#static` nécessaire car `--virtual-time-budget` headless ne fait pas avancer `performance.now()`.
- Pas d'accès SSH d'onzep vers `jd-mint` : pour l'y faire tourner, copier le dossier (clé USB, `dbup`) et lancer `./run.sh` — mêmes flags ; vérifier le renderer dans les logs.
- **Premier câblage réel (jd-mint, 2026-12-25)** : MacBook Air 13" (Intel HD Graphics 5000, OpenGL 4.6), 75,3 fps à 1024×768 en **miroir** ; l'image arrive bien à la TV Curtis via le boîtier. Sur les photos : le sketch LCD (`index.html`, papier blanc) était affiché — fond trop lumineux sur le tube, et image déchirée en diagonale + bande grise (verrouillage vertical / PAL-NTSC / mode 1024×768). À corriger : `noel-crt.html`, 640×480, NTSC + V-HOLD. (Le 75 fps vient du miroir non vsync ; la TV ne verra que 60 Hz.) Suite : passage à `noel-crt.html` OK à la TV, puis cadrage recentré (v2) parce que le bas de l'écran restait vide.

## Notes

- Ressources onzep : 3,7 Go RAM (1,9 libres), 4,7 Go disque libres, i5-3317U 2c/4t → éviter les stacks lourdes en parallèle.
- Pas encore de licence : ajouter un `LICENSE` (MIT, CC-BY) si le dépôt doit être réutilisé.
