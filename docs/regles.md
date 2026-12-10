# Règles du jeu

## Le héros

On joue un chevalier en armure bleue et blanche, avec une épée et un bouclier. **Il est invincible.** Quand un ennemi le touche, il est seulement repoussé et clignote un instant. On ne peut pas perdre.

## Le monde

- Le monde mesure 160 × 160 cases et il boucle : si on marche tout droit, on revient au point de départ. Il est différent à chaque partie.
- Il y a des collines, des montagnes, des nuages, et il fait toujours jour.
- **4 villages**, chacun avec un puits, 4 maisons colorées et 4 habitants qui se promènent.
- **Le château des Grognons** : un grand château sombre entouré de douves orange, avec des tours et un donjon. Le Roi Grognon y habite.
- **La plateforme du ciel** : une grande plateforme blanche, bordée de jaune, avec une croix rose et un poteau rouge à chaque coin. Elle flotte tout en haut, au milieu des nuages, devant le point de départ et un peu à droite. On y monte en jetpack. Aucun Grognon n'apparaît là-haut : c'est un bon endroit pour construire tranquille.
- Pour changer de monde : Pause, puis **Nouvelle île**. Attention, l'île en cours est remplacée : voir [sauvegardes.md](sauvegardes.md).
- Les sauvegardes gardent le monde et les constructions d'une fois sur l'autre.

## Les briques

La barre du bas contient 9 briques : rouge, bleue, jaune, verte, orange, rose, cyan, blanche et TNT. La brique choisie est surélevée.

- **Poser** : une brique fantôme montre où elle va tomber. Si on pose en plein saut, la brique se met sous les pieds. C'est comme ça qu'on monte une tour.
- **Prendre** (taper un bloc) : le bloc disparaît et va dans la barre. Un bloc qui n'est pas dans la barre, comme de l'herbe ou du bois, remplace la brique choisie.
- **Casser** : le bloc encadré en rouge disparaît, sans aller dans la barre.
- On ne peut pas casser le sol tout en bas du monde.

## Les Grognons

Les Grognons sont des méchants en forme de cube, avec un casque à cornes. Quand on les tape, ils se changent en briques colorées.

| Grognon | Comment le reconnaître | Ce qu'il fait |
|---|---|---|
| Chevalier | Cube de couleur, casque gris à cornes, épée, hache, pioche ou casse-tête | Attaque au corps à corps |
| Chevalier à bouclier | Comme le chevalier, avec un bouclier bleu | Il faut 2 coups : le premier casse le bouclier |
| Soldat | Cube violet foncé, casque noir à crête rouge, lance et bouclier | Plus rapide. Il faut 2 coups |
| Archer | Cube vert, casque noir, arc | Tire des flèches rouges de loin |

- Un Grognon à pioche **creuse à travers les murs** pour atteindre le héros.
- Un nouveau Grognon arrive toutes les 3 secondes, tant qu'il y en a moins de 6 autour du héros. Ceux qui restent trop loin disparaissent.
- Près du château des Grognons, ils sont plus nombreux (jusqu'à 11), et des archers montent sur les remparts.

### L'armée méchante

Toutes les 70 secondes, une armée de 10 Grognons arrive en groupe (6 soldats, 3 archers et 1 chevalier). Un message prévient : « Une armée méchante arrive ! ». La première armée arrive 25 secondes après le début.

### Le Roi Grognon

- Il est deux fois plus grand que les autres et porte une couronne dorée. Il garde son château et ne s'en éloigne pas.
- Il faut lui retirer 6 points de vie : **6 coups normaux ou 3 coups forts**. Une TNT compte comme un coup fort.
- Quand il est vaincu, il y a un feu d'artifice et le score gagne **10 points**. Un nouveau Roi revient 1 minute 30 plus tard.

## Les amis

### L'armée gentille

- 10 soldats suivent le héros en rang derrière lui : 7 avec une lance et 3 archers. Ils attaquent les Grognons qui s'approchent.
- Les Grognons peuvent les toucher. Un soldat tombe après 3 coups.
- Si des soldats tombent, un nouveau arrive toutes les 15 secondes. S'ils tombent tous, toute l'armée revient d'un coup.
- On peut l'activer ou la désactiver dans le menu Pause (**Armée gentille : oui / non**). Le jeu s'en souvient d'une partie à l'autre.

### Les soldats du château magique

Le château magique, fait avec la baguette, arrive avec ses propres gardes : 5 soldats à lance devant la porte et 4 archers sur les remparts. Ils restent près du château.

### Les habitants

Il y a 4 habitants dans chaque village, avec des robes et des chapeaux colorés. Si on les tape à côté d'eux, ils lèvent le bras et disent une phrase, par exemple « Bonjour chevalier ! » ou « Tu veux une carotte ? ».

## Les voitures et les camions

- Au départ, il y a 2 voitures et 1 camion près du héros. D'autres apparaissent devant lui quand il n'y en a plus aux alentours.
- On **monte** en tapant à côté du véhicule et on **descend** en tapant de nouveau.
- La voiture va plus vite que le camion. Les deux vont bien plus vite qu'à pied.
- Un Grognon renversé à pleine vitesse se change en briques.
- Une TNT lancée depuis un véhicule va plus loin.

## Sauter et voler

- **Triple saut** : on court, puis on saute de nouveau juste en retombant, deux fois de suite. Chaque saut va plus haut, et le troisième fait un salto.
- **Jetpack** : en l'air, on garde le bouton de saut appuyé. Le héros s'envole avec des flammes sous les pieds, jusqu'à une hauteur maximale.

## Le score

Le compteur « Méchants en briques », en haut, compte les Grognons vaincus :

- un Grognon changé en briques ou pris dans une explosion : **+1** ;
- le Roi Grognon : **+10**.

Les Grognons vaincus par l'armée gentille ou les voitures comptent aussi.
