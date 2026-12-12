# Urban Eye

« there. » est mon application Expo (SDK 58, Expo Router). Elle sert à photographier les stickers, enseignes, graffs, pochoirs et trucs WTF de Bruxelles, et à les placer sur une carte. C'est un projet noté, et le dépôt est public : aucun secret n'y entre.

## Lancer le projet

- `npm install`, puis `npx expo start`. Scanner le QR code avec Expo Go, ou taper `w` pour la version web.
- Le fichier `.env`, absent du dépôt, doit exister à la racine avec deux variables :
  - `EXPO_PUBLIC_API_URL` : l'adresse de api.php ;
  - `EXPO_PUBLIC_CLE_API` : la clé d'écriture.

  Après un changement de `.env`, relancer avec `npx expo start --clear`.
- Avant de dire qu'un travail est fini, lancer `npx expo lint` et `npx expo-doctor`.
- Le build Android, installé par le test interne de Google Play :
  - `eas build --platform android --profile production` ;
  - puis déposer le .aab dans la Play Console (Test interne > Créer une version) ;
  - le code de version monte seul (`autoIncrement` dans eas.json).
- La carte web : ouvrir `carte/index.html` dans un navigateur. Elle lit l'API en ligne.

## Trois fichiers, trois rôles

- `src/theme.js` : la direction artistique en un seul endroit. On y trouve :
  - les couleurs ;
  - les polices (Bricolage Grotesque et Space Mono) ;
  - les cinq catégories, chacune avec son libellé, sa couleur, son encre et la forme de sa pastille.
- `src/api.js` : le seul fichier qui parle au serveur.
  - Il offre `lireCaptures()`, `lireCapture(id)` et `envoyerCapture(...)`.
  - Il lit l'adresse et la clé dans `.env`.
- Les écrans, dans `app/` (Expo Router) :
  - `_layout.js` : la pile d'écrans, le chargement des polices et l'écran de démarrage ;
  - `index.js` : la grille et ses filtres ;
  - `capture/[id].js` : la fiche d'une capture ;
  - `nouvelle.js` : la photo, la position et le formulaire d'envoi.

  Les composants (EnTete, Carte, Fiche, Filtres, Pastille) sont dans `src/components/`.

## Mon backend

- PHP et MySQL chez o2switch : https://elliot.techniques-graphiques.be/urban-eye-serveur/api/api.php
  - `GET api.php` renvoie toutes les captures (`{ "data": [...] }`), triées par titre de A à Z.
  - `GET api.php?id=3` renvoie une capture, ou 404 si elle n'existe pas.
  - `POST api.php` crée une capture. Le corps est en JSON, avec la photo en base64, et la clé passe dans l'en-tête `X-Cle`. La réponse est 201 si tout va bien, 401 sans la bonne clé, 422 si un champ est faux.
- Les champs d'une capture : `id`, `titre`, `lieu`, `date`, `categorie`, `forme`, `image`, `lat`, `lng`, `auteur`.
- Le code du serveur est dans `serveur/` : `api/api.php` pour l'API, `base/` pour les scripts SQL de la table `captures`. Pour le modifier :
  1. modifier `serveur/api/api.php` ;
  2. le recopier dans `C:\xampp\htdocs\urban-eye-serveur` et le tester en local ;
  3. le mettre en ligne avec l'île myDevBoard (`ile envoyer`), en lançant toujours `--essai` d'abord.
- La clé d'écriture est dans `.env` et dans `serveur/api/identifiants.php`, deux fichiers ignorés par Git. Sa valeur n'est jamais écrite ici.
- La carte web (`carte/`, Leaflet) est en ligne à https://elliot.techniques-graphiques.be/carte/

## Les règles du projet

- Ma fiche personnelle : le champ forme (rond, ovale, rectangle, libre), le tri par titre de A à Z, la catégorie pochoirs.
- Prends les couleurs et les polices dans `src/theme.js`, jamais en dur dans un écran, parce qu'une seule source garde la DA cohérente.
- Passe par `src/api.js` pour tout appel au serveur, parce que les écrans ne doivent connaître ni son adresse ni la forme de ses réponses.
- Mets les écrans dans `app/` à la racine, et non dans `src/app/` comme le dit AGENTS.md, parce que le cours construit le projet ainsi.
- Installe un paquet avec `npx expo install`, jamais avec `npm install <paquet>`, parce qu'il choisit la version compatible avec le SDK 58.
- Ne mets jamais la clé d'écriture dans un fichier suivi par Git, parce que le dépôt est public.
- Ajoute une nouvelle catégorie ou une nouvelle forme à trois endroits à la fois : `theme.js`, la liste blanche de `api.php` et la carte (`carte.js`, `carte.css`). Le serveur refuse ce qu'il ne connaît pas (422).
- Garde un contraste d'au moins 4,5 pour 1 entre un texte et son fond, parce que c'est le minimum d'accessibilité (WCAG AA).
- Ne change plus `android.package` (be.heff.urbaneye.elliot), `owner`, `slug` ni `projectId` dans app.json, parce que la Play Console et le projet EAS de la classe y sont liés.
- Ne termine pas le nom de l'application par un point, parce que Gradle refuse un nom de projet qui finit par un point.
- Laisse-moi taper le code des exercices : guide, explique et relis, parce que je dois pouvoir expliquer chaque ligne de ce projet.
