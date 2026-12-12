# Liste de contrôle de sécurité - Urban Eye

Prénom : Elliot
Backend : PHP et MySQL
Adresse du serveur en ligne : https://elliot.techniques-graphiques.be/urban-eye-serveur/api/api.php

Cochez un point (`[x]`) seulement quand sa preuve est écrite à côté : un fichier et un numéro de ligne,
ou une commande et la réponse obtenue. Un point coché sans preuve ne compte pas.

| # | Point | Coché | Preuve |
|---|---|---|---|
| 1 | Le mot de passe de la base n'est pas dans le dépôt, ni dans son historique | [x] | `serveur/api/.gitignore`, ligne 2 : `identifiants.php` ; `git log --all -p` : une seule ligne `mot_de_passe = '`, celle du modèle (`''`) |
| 2 | La clé d'écriture n'est pas dans le dépôt | [x] | Serveur : `identifiants.php` ignoré par Git. Application : la clé est dans `.env`, ignoré par `.gitignore` ligne 34 (`git check-ignore -v .env` : `.gitignore:34:.env`), et lue par `src/api.js` ligne 11 (`process.env.EXPO_PUBLIC_CLE_API`). La clé apparaît 0 fois dans `git log --all -p` |
| 3 | Toute requête qui contient une donnée reçue est préparée | [x] | `api.php`, lignes 178 (INSERT), 198, 215 et 236 : `$pdo->prepare` avec des marqueurs (`:titre`, `:id`, `:categorie`) |
| 4 | Ce qui entre est contrôlé : titre, catégorie (liste blanche), position | [x] | `api.php`, lignes 122 (titre), 126 (catégorie, `in_array`) et 139 (position) ; tests 3, 4 et 6 en local : 422 |
| 5 | L'écriture exige la clé | [x] | `api.php`, lignes 86 (clé du modèle refusée) et 90 (`hash_equals`) ; `curl` sans `X-Cle` : 401 |
| 6 | Le type réel d'un fichier reçu est vérifié, et sa taille limitée | [x] | `api.php`, ligne 155 (8 Mo au plus) et lignes 165-167 (`finfo`) ; test 5 en local : 415 |
| 7 | Le nom d'un fichier reçu est choisi par le serveur | [x] | `api.php`, ligne 171 : `bin2hex(random_bytes(8))` ; test 7 en ligne : photo nommée `6b37eb3d58cc5af8.jpg` |
| 8 | Le dossier des photos n'exécute rien | [x] | `photos/.htaccess` ; un `.php` déposé dans `photos/` en local : 403 ; `curl` sur `photos/` en ligne : 403 |
| 9 | Une erreur en ligne ne montre ni message de la base, ni chemin de fichier | [x] | `connexion.php`, ligne 24 (« Base de données injoignable »), le détail seulement en local (lignes 31-33) ; `api.php`, ligne 191 (message sans détail si l'INSERT échoue) |
| 10 | Tout passe en https | [x] | `src/api.js`, ligne 9 : `BASE` en https ; mais l'adresse en `http://` répond aussi 200, sans redirection |

## La clé dans le build installé

La clé d'écriture n'est pas dans le dépôt, mais elle est dans l'application installée. Expo copie toute variable qui commence par `EXPO_PUBLIC_` dans le code du build : c'est pour cela que `.easignore` laisse passer `.env`, sinon l'application n'aurait pas la clé et ne pourrait pas envoyer de capture. Quelqu'un qui démonte le fichier .aab peut donc lire la clé et envoyer des captures à mon serveur.

Ce que j'en pense : c'est acceptable ici. C'est un projet d'école, installé seulement par le test interne de Google Play, et le serveur contrôle tout ce qui entre (points 4 à 8). Dans une vraie application publique, il faudrait des comptes : chaque personne se connecte, et le serveur vérifie qui écrit, au lieu d'une clé partagée cachée dans l'application.