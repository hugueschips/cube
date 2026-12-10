# Règles du jeu

## Le héros

On joue un chevalier en armure bleue et blanche, avec une épée et un bouclier. **Il est invincible.** Quand un ennemi le touche, il est seulement repoussé et clignote un instant. On ne peut pas perdre.

## Le monde

- Le monde mesure 160 × 160 cases et il boucle : si on marche tout droit, on revient au point de départ. Il est différent à chaque partie.
- Il y a des collines, des montagnes, des nuages, et il fait toujours jour.
- **4 villages**, chacun avec un puits, 4 maisons colorées et 4 habitants qui se promènent.
- **Le château des Grognons** : un grand château sombre entouré de douves orange, avec 4 tours d'angle creuses (7 × 7 cases, avec un escalier) et un donjon. Le Roi Grognon y habite.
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

## Les clés, les coffres et les étoiles

C'est la grande quête de l'île : 5 clés, 5 coffres et 5 étoiles.

### Les clés

- Il y a **5 clés cachées** sur l'île : rouge, bleue, jaune, verte et rose.
- Chaque clé a **la forme d'une vraie clé**, posée à plat : un anneau, une longue tige et des dents. Elle mesure 8 cases de long sur 3 de large, dans sa couleur, avec deux reflets dorés sur l'anneau.
- Elles sont **enterrées dans une petite cave, 4 cases sous le sol**. Une bande de 4 Grognons les garde, et quand on en abat, d'autres arrivent.
- Deux indices montrent où creuser :
  - **une croix blanche flotte dans le ciel**, une dizaine de cases au-dessus du sol. Elle est décalée pour que **son ombre tombe pile sur la clé** : on peut la repérer de loin, puis suivre l'ombre ;
  - sur le sol, l'herbe dessine une **croix discrète** en diagonale, d'un vert un peu plus foncé.
- La clé est sous le centre de ces croix.
- À moins de 16 cases d'une clé, un message prévient, par exemple : « Une clé rouge est cachée sous les Grognons ! ».
- Pour prendre une clé, on creuse jusqu'à la cave, puis **on marche dessus** : elle est ramassée toute seule.
- Une clé n'est pas un bloc : on ne peut ni la casser ni la faire exploser. Si on creuse sous elle, **elle tombe**.
- Les clés trouvées s'affichent en haut de l'écran, à côté des étoiles.

### Les coffres

- Les **5 coffres** sont dans le château des Grognons : un dans le donjon, et un au centre de chacune des 4 tours d'angle, au rez-de-chaussée. Les tours sont creuses, avec deux portes côté cour et un escalier à l'intérieur pour monter.
- Un coffre est une grosse boîte sombre de **2 cases de large sur 2 de haut**. Il a une porte de la couleur de sa clé de chaque côté, avec une poignée.
- **Les coffres sont indestructibles** : on ne peut ni les casser, ni les prendre, ni les faire exploser, ni passer à travers. Mais si on enlève les blocs dessous, **ils tombent**.
- Pour ouvrir un coffre, **on s'en approche avec la clé de la même couleur** : les portes disparaissent et le message « Coffre … ouvert ! Une étoile de plus ! » apparaît. Sans la bonne clé, un message dit : « Il faut la clé … ! ».

### Les étoiles

- Chaque coffre ouvert donne **une étoile**, avec un feu d'artifice. Il y a 5 étoiles en tout.
- Les étoiles s'affichent en haut de l'écran (★★☆☆☆) et flottent au-dessus de la tête du héros.
- Chaque étoile rend le héros plus fort :
  - il court plus vite, à pied comme en voiture ;
  - son jetpack monte plus vite et plus haut ;
  - ses armes touchent plus loin.
- **À partir de 2 étoiles, tous les coups sont des coups forts**, quelle que soit l'arme. Les coups lancent alors des étincelles dorées.
- Les clés, les étoiles, et la place des clés et des coffres qui sont tombés, sont sauvegardées. « Nouvelle île » remet tout à zéro.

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
