# LexMusique

App de musique personnelle, noir et orange, sans annonces ajoutées. Produit du Québec.

- **YouTube** : lecteur officiel, vidéo visible pendant la lecture. Colle un lien, ou ajoute ta clé dans Réglages pour chercher par nom.
- **Audius** : musique indépendante gratuite, sans clé.
- **MP3** : tes fichiers restent sur ton appareil et jouent hors ligne.
- Favoris, playlists, file d'attente, aléatoire, répétition, sauvegarde.

## Mettre en ligne

Settings > Pages > Deploy from a branch > `main` > `/ (root)` > Save.
Sur Android, ouvre l'adresse dans Chrome, puis menu > Ajouter à l'écran d'accueil.

Ne mets jamais ta clé YouTube dans ce dépôt.

## Publier une mise à jour

Change le numéro dans `version.json` et `VERSION` dans `index.html` (le même aux deux places), puis envoie sur `main`. L'app affiche l'avis toute seule.
