# Notes techniques

Pour les parents qui veulent comprendre ou modifier le jeu.

## En bref

- Tout le jeu tient dans **un seul fichier**, `index.html` : le HTML, le CSS et le JavaScript.
- Il n'y a ni installation, ni compilation, ni serveur : on ouvre le fichier dans un navigateur récent.
- Deux éléments sont chargés depuis Internet :
  - [three.js r128](https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js) pour la 3D ;
  - les polices Google Fonts *Lilita One* (titres) et *Nunito* (texte).
- La manette passe par la *Gamepad API* du navigateur, et le son est généré par la *Web Audio API*. Il n'y a aucun fichier son.

## Organisation du code

Le script est découpé en sections, signalées par des commentaires `// ---------- … ----------`, dans cet ordre :

| Section | Rôle |
|---|---|
| Monde (boucle infinie) | Grille de blocs, génération du relief, villages (`makeVillage`), château des Grognons (`darkCastle`) |
| Rendu | Scène three.js, ciel, brouillard, soleil, nuages, texture des blocs, découpage en morceaux (*chunks*) |
| Modèles | Armes (`makeWeapon`), bouclier, modèle du héros |
| Son | `snd()` : petits bips synthétisés |
| Entrées | Clavier, souris, manette, réglages par défaut (`DEF`, `DEF_NIN`) |
| Assistant manette | Écran « Régler la manette » |
| UI | Barre de briques, messages, menus |
| Joueur | Collisions et apparition du héros |
| Méchants | Grognons, Roi Grognon, flèches, armée méchante |
| Construction | Poser, prendre et casser des blocs |
| Heure du coucher | Couvre-feu et bonus (`curfewCheck`), voir [temps-de-jeu.md](temps-de-jeu.md) |
| Menus à la manette | Navigation dans les menus au stick et à la croix |
| Château magique | `buildCastle` (baguette) |
| Soldats du château | Gardes du château et armée gentille |
| TNT | Mèches, bombes lancées, explosions |
| Voitures | Voitures et camions |
| Habitants | Villageois et leurs phrases (`SAY`) |
| Sauvegardes | `snapshot` et `restore` (état de la partie), `saveNow`, `loadSlot`, boutons du menu Pause |
| Boucle | `frame()` (rendu, chrono, caméra) et `step()` (une image de jeu) |

## Le monde

- C'est une grille de 160 × 160 cases sur 48 de haut (`W`, `D`, `H`), rangée dans un `Uint8Array`.
- Le monde **boucle** : les coordonnées sont prises modulo 160 (`wx`, `wz`). Les morceaux de 16 × 16 sont déplacés autour du joueur (`placeChunks`).
- Le relief est tiré au hasard à chaque chargement, avec un bruit lissé (`fbm`).
- Les villages sont toujours aux mêmes endroits : (100, 80), (30, 30), (135, 135) et (40, 125). Le château des Grognons est en (85, 18).
- **Les clés et les coffres ne sont pas des blocs** : ce sont des objets 3D à part (`KEYSPOTS`, `SAFES`). `tickProps` les dessine et les ramasse ou ouvre quand le héros s'en approche. `propFall` les fait tomber quand rien ne les porte. `collide` traite les coffres comme des murs.
- La plateforme du ciel est en (65, 100), à 40 cases de haut (`skyPlatform`). Les Grognons n'apparaissent pas au-dessus de 36 cases de haut.
- Une sauvegarde garde la graine du monde (`seed`) et seulement les cases qui diffèrent du monde généré. C'est pourquoi elle reste petite. Voir [sauvegardes.md](sauvegardes.md).

### Les blocs

| N° | Bloc |
|---|---|
| 1 | Herbe |
| 2 | Terre |
| 3 | Pierre |
| 4 | Bois |
| 7 | Brique rouge |
| 8 | Brique bleue |
| 9 | Brique jaune |
| 10 | Brique blanche |
| 11 | Brique violette |
| 12 | Brique orange |
| 13 | Brique verte |
| 14 | Brique rose |
| 15 | Brique cyan |
| 16 | TNT |
| 17 | Pierre sombre (château des Grognons) |
| 18 | Violet foncé (toits du château des Grognons) |
| 19 | Orange vif (douves et fenêtres du château des Grognons) |
| 21 à 30 | Anciens blocs de clés et de coffres. Ils ne sont plus posés dans le monde, mais le code les gère encore |
| 31 | Herbe un peu plus foncée (croix au-dessus des clés) |

Les couleurs sont dans `PAL`. La barre de briques est dans `HOT`.

## Données gardées dans le navigateur

Le jeu garde quelques réglages dans le `localStorage` du navigateur :

| Clé | Contenu |
|---|---|
| `cube-bind2` | Réglage de la manette fait avec l'assistant |
| `cube-army` | Armée gentille activée (`1`) ou non (`0`) |
| `cube-bonus-AAAA-M-J` | Heure de fin du bonus de 3 minutes de ce jour-là |
| `cube-time-AAAA-M-J` | Temps de jeu de ce jour-là, en secondes (le chrono) |
| `cube-breaks-AAAA-M-J` | Nombre de pauses des yeux déjà faites ce jour-là |
| `cube-breakend` | Heure de fin de la pause des yeux en cours |
| `cube-save-auto` | Sauvegarde automatique (toutes les 30 secondes) |
| `cube-save-heure` | Sauvegarde de l'heure |
| `cube-hour-t` | Heure de la dernière sauvegarde de l'heure |

Dans la version en ligne, sur Claude, les sauvegardes `auto` et `heure` sont aussi copiées dans le compte Claude (`claude.use('db')`). Le bouton « Télécharger la sauvegarde » passe aussi par Claude (`claude.use('downloads')`). Dans la copie locale, ces deux fonctions n'existent pas : le jeu s'en passe sans erreur.

Pour tout remettre à zéro, il faut effacer les données du site dans le navigateur.

## Réglages faciles à modifier

| Quoi | Où chercher |
|---|---|
| Durée d'un tour, heures du coucher, bonus | Voir [temps-de-jeu.md](temps-de-jeu.md) |
| Phrases des habitants | `const folks=[],SAY=[` |
| Nombre de soldats de l'armée gentille | `for(let i=0;i<10;i++)` dans `tickArmy` |
| Fréquence de l'armée méchante | `badT=70` (secondes entre deux armées) |
| Points de vie du Roi Grognon | `e.hp=6` dans `spawnBoss` |
| Retour du Roi après sa défaite | `bossT=90` (secondes) |
| Vitesse à pied, en voiture et en camion | `maxS=pl.car?(pl.car.truck?13:17):7.5` |
| Briques de la barre | `const HOT=[…]` |
| Places des clés | `placeKeys` (aujourd'hui : (20, 70), (120, 22), (150, 95), (100, 145) et (10, 150)) |
| Forme des clés | `KEYSHAPE` : les cases de la clé, sur une grille de 8 × 3 |
| Croix flottantes au-dessus des clés | `skyX` : décalées selon la direction du soleil, qui est fixe, pour que l'ombre tombe sur la clé |
| Places des coffres | `addSafe`, appelé à la fin de `darkCastle` |
| Tours du château des Grognons | `tw(…)` dans `darkCastle` : taille, hauteur, portes et escalier |
| Bonus de chaque étoile | `*(1+.12*stars)` pour la vitesse, `+.4*stars` pour la portée, `stars>=2` pour les coups forts, `3*stars` pour la hauteur du jetpack |

## Point connu

Le bouclier bloque les **flèches** quand le héros leur tourne le dos, au lieu de quand il leur fait face. Le héros est aussi poussé vers l'archer au lieu de s'en éloigner. Ça vient de `tickEArrows`, qui inverse la direction envoyée à `hitPlayer`. Les coups au corps à corps marchent normalement.
