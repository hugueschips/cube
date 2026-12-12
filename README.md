# Cube

Un jeu de briques en 3D pour les enfants, dans un seul fichier HTML.

On est un chevalier invincible dans un monde sans fin. On construit avec des briques de toutes les couleurs, on visite des villages, on conduit des voitures et on affronte les Grognons. Un Grognon qu'on tape se change en briques.

## Lancer le jeu

1. Double-cliquer sur `index.html` : le jeu s'ouvre dans le navigateur.
   On peut aussi taper `make run` dans un terminal, dans ce dossier : le jeu s'ouvre dans Brave, **en plein écran**.
   La première fois, macOS demande d'autoriser le Terminal à contrôler l'ordinateur : il faut accepter, et cocher le Terminal dans Réglages Système > Confidentialité et sécurité > Accessibilité.
2. Pour jouer à la manette, la connecter en Bluetooth puis appuyer sur un de ses boutons.
3. Cliquer sur **Jouer !**, ou appuyer sur START à la manette.

Il faut une connexion Internet, car le moteur 3D (three.js) et les polices sont chargés en ligne. Il n'y a rien à installer.

La partie se sauvegarde toute seule toutes les 30 secondes. Quand on rouvre la page, on reprend là où on en était : voir [docs/sauvegardes.md](docs/sauvegardes.md).

## Ce qu'on peut faire

- Poser, prendre et casser des briques de 9 couleurs, dont une brique de TNT.
- Explorer un monde qui boucle : si on marche tout droit, on finit par revenir au départ.
- Parler aux habitants des 4 villages.
- Monter dans des voitures et des camions.
- Changer d'arme parmi 7 : mains, épée, hache, pioche, casse-tête, baguette magique et TNT à lancer.
- Faire apparaître un château magique avec la baguette.
- Être suivi par une armée gentille de 10 soldats.
- Attaquer le château des Grognons et vaincre le Roi Grognon.
- Trouver les 5 clés cachées, ouvrir les coffres du château des Grognons et gagner des étoiles qui rendent plus fort.
- Faire un triple saut et voler avec un jetpack, jusqu'à la grande plateforme dans le ciel.
- Sentir la manette vibrer quand on se fait taper ou qu'on atterrit fort.

## Temps de jeu

- **Toutes les 10 minutes de jeu, une pause d'une minute** : on repose ses yeux et on passe la manette au frère. Le chrono compte tout le temps de jeu de la journée.
- **À 19h40, le jeu s'arrête.** Avant 19h50, on peut gagner 3 minutes de plus, une fois par jour, si les dents sont brossées. Un parent doit alors répondre à une multiplication.
- **À 20h00, c'est fini pour la journée.** Le jeu se débloque à 6h00 le lendemain.
- **Un soir spécial**, on peut donner une autre heure de fin pour une seule date (par exemple jusqu'à minuit le 12 décembre 2026).

Tous les détails, et comment changer ces horaires : [docs/temps-de-jeu.md](docs/temps-de-jeu.md).

## Documentation

| Fichier | Contenu |
|---|---|
| [docs/regles.md](docs/regles.md) | Les règles : le monde, les briques, les Grognons, les amis, les voitures, le score |
| [docs/commandes.md](docs/commandes.md) | Le clavier, la manette et le réglage de la manette |
| [docs/armes.md](docs/armes.md) | Les 7 armes, le bouclier et la TNT |
| [docs/temps-de-jeu.md](docs/temps-de-jeu.md) | Le chrono du jour, la pause toutes les 10 minutes, l'heure du coucher et le bonus |
| [docs/sauvegardes.md](docs/sauvegardes.md) | Les sauvegardes automatiques, la sauvegarde de l'heure et les fichiers |
| [docs/technique.md](docs/technique.md) | Pour les parents : le code, les réglages faciles à modifier, les données enregistrées |

## Contenu du dépôt

```
index.html   le jeu (tout le code est dans ce fichier)
Makefile     make run : ouvre le jeu dans Brave, en plein écran
outils/      petit script qui met Brave en plein écran
README.md    ce fichier
docs/        la documentation
```
