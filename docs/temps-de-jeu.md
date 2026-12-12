# Temps de jeu

Le jeu limite le temps de jeu de deux façons : une pause d'une minute toutes les 10 minutes, et une heure du coucher.

## Le chrono du jour

- Le chrono « Temps », en haut à gauche, compte **tout le temps de jeu de la journée**. Au-delà d'une heure, il s'affiche en heures, minutes et secondes, par exemple 1:05:30.
- Il ne compte que quand on joue : il s'arrête pendant la pause, dans les menus et pendant la pause des yeux.
- Il est gardé dans le navigateur, donc il ne repart pas à zéro si on recharge la page. Il repart à zéro le lendemain.

## La pause toutes les 10 minutes

- Toutes les 10 minutes de jeu (à 10:00, 20:00, 30:00…), le jeu s'arrête et affiche : « Pause ! 10 minutes de jeu. Passe la manette à ton frère ».
- Un compte à rebours d'**une minute** démarre : « Repose tes yeux une minute ».
- Pendant ce temps, le bouton affiche « Attends… » et ne marche pas. À la fin, il devient **C'est parti !** et on peut reprendre.
- Recharger la page ne fait pas sauter la pause : le compte à rebours continue là où il en était.

## L'heure du coucher

L'heure vient de l'horloge de l'ordinateur. Le jeu la vérifie chaque seconde, même sur l'écran titre.

| Heure | Ce qui se passe |
|---|---|
| **19h40** | Le jeu s'arrête : « C'est l'heure d'arrêter ! » |
| De 19h40 à **19h50** | On peut demander le bonus de 3 minutes, une seule fois par jour (voir plus bas) |
| **20h00** | « Bonne nuit ! » : le jeu est fini pour la journée, même pendant un bonus |
| De 20h00 à **6h00** | Le jeu reste bloqué |
| **6h00** | Le jeu se débloque |

### Le bonus « dents brossées »

- Entre 19h40 et 19h50, l'écran d'arrêt propose : « Dents brossées avant 19h50 ? 3 minutes de plus ! ».
- Un parent doit répondre à une multiplication, par exemple 23 × 7. Le premier nombre va de 12 à 41, le second de 3 à 9.
- Une bonne réponse donne **3 minutes de jeu en plus**. Une mauvaise réponse affiche une nouvelle question.
- Le bonus ne marche **qu'une fois par jour**. Après les 3 minutes, l'écran dit « Les 3 minutes sont finies ! ».
- Le bonus ne va jamais au-delà de 20h00.

### Une exception pour un jour précis

Pour un soir spécial, on peut donner une autre heure de fin pour une seule date. Ce soir-là :

- le jeu continue jusqu'à cette heure, sans arrêt à 19h40 ;
- à cette heure, il s'arrête pour de bon, sans proposer de bonus. L'écran dit « C'est l'heure : le jeu est fini pour aujourd'hui. À demain ! » ;
- le lendemain, les horaires habituels reviennent tout seuls.

Les exceptions se trouvent dans `EXTRA`, juste au-dessus de `curfewCheck`. Chaque date est écrite sans zéro devant le mois ni le jour (année-mois-jour), suivie de l'heure de fin en minutes :

```js
const EXTRA={'2026-12-7':20*60+20,'2026-12-12':24*60};
```

Ici, le jeu s'arrête à 20h20 le 7 décembre 2026, et à minuit (`24*60`) le 12 décembre 2026. Pour ajouter un autre soir, on ajoute une date de plus, séparée par une virgule, par exemple `'2026-12-24':21*60` pour 21h00 le 24 décembre.

## Changer les réglages

Tout se trouve dans `index.html`. Il faut ouvrir le fichier dans un éditeur de texte et chercher les mots indiqués.

| Réglage | Chercher | Valeur actuelle |
|---|---|---|
| Temps de jeu entre deux pauses | `TURN=600` | 600 secondes, soit 10 minutes |
| Durée de la pause des yeux | `60000` (dans `startBreak`) | 60 000 millisecondes, soit 1 minute |
| Début de l'arrêt | `19*60+40` (dans `curfewCheck`) | 19h40 |
| Arrêt définitif | `20*60` (dans `curfewCheck`) | 20h00 |
| Fin du blocage le matin | `6*60` (dans `curfewCheck`, deux fois) | 6h00 |
| Limite pour demander le bonus | `19*60+50` (dans `curfewCheck`) | 19h50 |
| Durée du bonus | `180000` | 180 000 millisecondes, soit 3 minutes |
| Taille de la multiplication | `newQ` | De 12 à 41, multiplié par 3 à 9 |
| Exceptions pour un jour précis | `const EXTRA=` | Le 7 décembre 2026 jusqu'à 20h20, le 12 décembre 2026 jusqu'à minuit |

Les heures sont écrites en minutes depuis minuit : `19*60+40` veut dire 19 h et 40 min. Pour 19h30, on écrirait `19*60+30`.

Le texte affiché à l'écran, comme « Il est 19h40 » ou « Il est 20h », est écrit à part, juste en dessous dans `curfewCheck`, et dans l'écran `curfew` en haut du fichier. Il faut le changer aussi si on change les heures.

Le texte de la pause, « Passe la manette à ton frère », se trouve dans l'écran `turn` en haut du fichier. Si on change la durée de la pause, il faut aussi changer le `1:00` affiché dans cet écran.
