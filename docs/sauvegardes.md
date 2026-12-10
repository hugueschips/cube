# Sauvegardes

Le jeu sauvegarde la partie tout seul. Quand on rouvre la page, même après avoir redémarré l'ordinateur, on reprend là où on en était.

## Quand le jeu sauvegarde

- Toutes les **30 secondes** pendant qu'on joue.
- Quand on met le jeu en **pause**.
- Quand on change d'onglet ou qu'on réduit la fenêtre.
- Au début de chaque pause des yeux.

Le message « Partie sauvegardée » s'affiche un instant en bas à droite. Le menu Pause indique l'heure de la dernière sauvegarde.

## Ce qui est sauvegardé

- Le monde, avec toutes les briques posées, prises ou cassées et les trous de TNT.
- La place du héros et la position de la caméra.
- Le score, la barre de briques, la brique choisie et l'arme.
- Les clés trouvées, les coffres ouverts et les étoiles, ainsi que la place des clés et des coffres s'ils sont tombés.
- Le château magique, ses gardes, les voitures et les camions.

Les Grognons, l'armée gentille et le Roi Grognon ne sont pas sauvegardés : ils réapparaissent d'eux-mêmes.

## La sauvegarde de l'heure

En plus de la sauvegarde automatique, le jeu garde **une sauvegarde par heure**.

Dans le menu Pause, **Revenir à la sauvegarde de l'heure** recharge cette sauvegarde. C'est utile si quelque chose a été cassé par erreur, ou après un clic sur « Nouvelle île » par accident.

Attention : 30 secondes après « Nouvelle île », la nouvelle île remplace la sauvegarde automatique. Il ne reste alors que la sauvegarde de l'heure.

## Garder une sauvegarde dans un fichier

Dans le menu Pause :

- **Télécharger la sauvegarde** enregistre la partie dans un fichier `cube-sauvegarde-AAAA-M-J.json`. Ce bouton ne marche que dans la version en ligne du jeu, sur Claude.
- **Ouvrir un fichier** recharge une partie depuis un tel fichier. Ce bouton marche partout, aussi dans la copie sur l'ordinateur.

C'est aussi le moyen de passer une partie de la version en ligne à la copie sur l'ordinateur : on télécharge le fichier en ligne, puis on l'ouvre dans la copie locale.

## Version en ligne et copie sur l'ordinateur

Les deux versions ont **chacune leurs propres sauvegardes**.

| | Version en ligne (sur Claude) | Copie sur l'ordinateur (`index.html`) |
|---|---|---|
| Sauvegarde automatique et de l'heure | Oui, dans le navigateur et dans le compte Claude | Oui, dans le navigateur seulement |
| Retrouver sa partie sur un autre appareil | Oui | Non |
| Télécharger la sauvegarde | Oui | Non |
| Ouvrir un fichier | Oui | Oui |

Une partie faite en ligne n'apparaît donc pas dans la copie locale, et inversement, sauf si on passe par un fichier.

Effacer les données du site dans le navigateur efface aussi les sauvegardes de la copie locale.
