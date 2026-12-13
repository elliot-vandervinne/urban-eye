# Journal de pilotage - Urban Eye

Une entrée par séance. Quelques lignes par rubrique : des faits, pas des phrases toutes faites.

## Mercredi 25 novembre 2026 - Jalon 1 : la grille filtrable (rattrapage de la séance 14)

### Ce que mon application fait de plus qu'au début de la séance

- Mon app affiche la grille filtrable : 8 captures sur deux colonnes, une barre de filtres (Tout, Stickers, Enseignes, Graff, WTF) et le nombre de captures dans l'en-tête.

### Ce que j'ai demandé à l'assistant

(Le but que je lui ai donné, pas le texte mot pour mot.)

- De m'expliquer le code de la page et du kit.
- De vérifier mon poste et de lire les pages du cours pour faire un plan de rattrapage.
- De télécharger et copier le kit : le site bloque les robots, donc je l'ai téléchargé moi-même et il l'a copié dans le projet.
- D'écrire EnTete.js et App.js à ma place : il a refusé, à cause de la consigne de la page du cours. J'ai copié le code de la page moi-même.

### Ce que j'ai corrigé ou refusé, et pourquoi

- J'avais lancé `npx expo start` dans un dossier vide (« package.json does not exist ») : j'ai relancé dans le dossier du projet.
- J'ai repris le projet urban-eye de la séance 13 d'AMM au lieu d'en créer un nouveau, comme le dit la page.
- J'ai changé l'ordre de mon rattrapage : l'app Expo avant la PWA, parce que les jalons s'enchaînent et que le jalon 6 est le 1er décembre.

### Ce que je ne sais pas encore expliquer

- Le chemin d'un toucher sur un filtre jusqu'à la grille (onChoisir, setFiltre, filtre, visibles).
- Pourquoi le filtre compare la clé 'graff' et pas le label 'Graff'.
- Le ternaire `condition ? si_oui : si_non` : je me suis trompé sur la forme de la pastille.


## Lundi 30 novembre 2026 - Jalon 2 : la fiche d'une capture (rattrapage de la séance 15)

### Ce que mon application fait de plus qu'au début de la séance

- Toucher une carte ouvre sa fiche (/capture/3) : grande photo, catégorie, titre, lieu, date.
- La flèche retour ramène à la grille ; /capture/999 affiche « Capture introuvable ».

### Ce que j'ai demandé à l'assistant

- De lire les pages du cours et de me dire où j'en étais : il m'a fait un plan de rattrapage.
- De faire la config de l'exercice 1 : il a changé "main", ajouté "scheme", déplacé App.js dans app/index.js et supprimé index.js.
- J'ai écrit moi-même _layout.js, capture/[id].js, Fiche.js et le lien dans Carte.js.
- De relire chaque fichier après moi, et de compléter ce journal à partir de ce qu'on a fait.
- De tester /capture/999 dans le navigateur : il a installé react-native-web (pour la touche w) et vérifié l'écran « Capture introuvable ».

### Ce que j'ai corrigé ou refusé, et pourquoi

- « Something went wrong » deux fois : _layout.js puis [id].js étaient vides (créés, pas remplis/enregistrés).
- Le dossier app/ est à la racine, à côté de src/, comme le demande le cours, et pas dans src/app/ comme le dit AGENTS.md.

### Ce que je ne sais pas encore expliquer

- Pourquoi les imports passent de './src/' à '../src/' dans app/index.js, puis à '../../src/' dans app/capture/[id].js.
- À quoi sert asChild sur le Link de la carte.
- Pourquoi on compare String(c.id) === String(id) et pas c.id === id.

## Lundi 30 novembre 2026 - Jalon 3 : de vraies données (rattrapage de la séance 17 d'AMM)

### Ce que mon application fait de plus qu'au début de la séance

- La barre de navigation prend les couleurs de theme.js ; la grille n'a pas de barre (EnTete suffit).
- La grille affiche les 24 photos de la classe, lues sur l'API d'Amorce par src/api.js.
- Pendant l'attente, une roue ; si le serveur ne répond pas, un message et « Réessayer » ; le filtre WTF (vide) affiche « Aucune capture dans cette catégorie. ».
- La fiche affiche la grande photo et l'auteur. captures.js et les images de démonstration sont supprimés.

### L'API d'Amorce (exercice 2)

- Adresse : https://api-amorce.techniques-graphiques.be/public/contributions?page=1 (items, total, pages).
- Champs utiles : id, category, lat, lng, taken_at, note, thumb_url, photo_url, author_pseudo.
- Ce qui manque : pas de nom de rue (le lieu devient les coordonnées), note presque toujours vide (« Sans titre »), date en AAAA-MM-JJ avec l'heure au lieu de JJ/MM/AAAA.

### Ce que j'ai demandé à l'assistant

(Le but que je lui ai donné, pas le texte mot pour mot.)

- De lire la page de la séance 17 et de me guider exercice par exercice ; j'ai copié le code de la page moi-même.
- De relire chaque fichier, de vérifier que l'application se construit, et de compléter ce journal.

### Ce que j'ai corrigé ou refusé, et pourquoi

- J'avais remplacé l'import de Filtres par celui d'api au lieu d'ajouter une ligne : Filtres n'existait plus. L'assistant l'a remis.
- J'avais confondu l'ordre de la liste (plus récentes d'abord) et l'ordre dans la date (taken_at : année-mois-jour).
- Test de l'erreur : /faux à la fin de BASE donne « Le serveur a répondu 404 » et le bouton « Réessayer » ; retiré ensuite.

### Ce que je ne sais pas encore expliquer

- Pourquoi useEffect a [] dans la grille et [id] dans la fiche.
- Ce que font async, await, try et catch dans charger().
- La différence entre undefined et null pour la capture de la fiche.
- Pourquoi l'image devient { uri: ... } dans traduire.


## Lundi 30 novembre 2026 - Jalon 5 : mon backend (rattrapage de la séance 16)

### Le backend que j'ai choisi, et pourquoi

- Choix : PHP et MySQL, en local avec XAMPP, puis en ligne sur mon sous-domaine.
- Pourquoi : j'ai pris l'habitude de PHP et MySQL (l'API du musée à la séance 10), et je ne maîtrise pas Supabase (les règles d'accès de la séance 11).
- Ce qui m'inquiète pour la suite (l'envoi des photos, au jalon 6) : rien de particulier pour l'instant.

### Ce que j'ai demandé à l'assistant

- De copier le kit dans htdocs et de créer identifiants.php à partir du modèle (valeurs XAMPP).
- De prendre deux images JPEG de moins de 1 Mo sur mon PC, de les copier dans photos/ (elliot-1.jpg, elliot-2.jpg) et de corriger mes deux captures.
- D'exporter ma table locale (base/captures-en-ligne.sql) pour l'importer en ligne avec mes 10 captures.
- De tester mes routes en local, puis en ligne : https://elliot.techniques-graphiques.be/urban-eye-serveur/api/api.php répond 200, ?id=3 une capture, ?id=999 la 404, ?id=abc la 400, en JSON.
- De faire l'envoi FTP à ma place : il a refusé, parce qu'il faut mon mot de passe. Je l'ai fait moi-même dans FileZilla.
- De copier le serveur dans mon dépôt (dossier serveur/) et de vérifier que identifiants.php reste hors de Git.

### Ce que j'ai corrigé ou refusé, et pourquoi

- Mes deux captures étaient en double, et leur image (« Capture d'écran ... », sans extension) n'existait pas dans photos/ : un nom avec espaces et accents casse l'adresse. Nouveaux noms simples : elliot-1.jpg, elliot-2.jpg.
- Ce sont des images provisoires (un schéma au bic, un dégradé) : à remplacer par de vraies photos de la ville.
- Exercice 3 : j'avais renommé le commentaire de la liste sans coller le bloc de l'id, donc ?id=3 renvoyait toute la liste (le bloc doit venir avant la liste, qui répond et s'arrête).
- Ensuite, la ligne $categorie = parametre('categorie') s'est retrouvée dans un commentaire : « Undefined variable $categorie » et une liste vide. L'assistant l'a remise sur sa propre ligne.
- En ligne, j'avais créé urban-eye-serveur dans le dossier api/ du musée, et son identifiants.php avait encore les valeurs XAMPP (« Base de données injoignable »). J'ai remonté le dossier à la racine et copié l'identifiants.php du musée (mêmes valeurs o2switch), puis supprimé la copie de mon Bureau.
- api.js : j'avais d'abord changé seulement BASE (le reste lisait encore Amorce), puis collé seulement la ligne BASE. J'ai recopié tout le bloc de la page et changé prenom en elliot.


## Mercredi 2 décembre 2026 - Jalon 4 : la photo et la position (rattrapage de la séance 18 d'AMM)

### Ce que mon application fait de plus qu'au début de la séance

- Un bouton « + » sur la grille ouvre l'écran « Nouvelle capture » (app/nouvelle.js, adresse /nouvelle).
- L'écran explique pourquoi il veut l'appareil photo avant que le téléphone pose la question ; après un refus définitif, il propose d'ouvrir les réglages.
- Le déclencheur prend la photo (quality 0.6), l'aperçu s'affiche, « Reprendre » revient à l'appareil.
- La position est relevée après la photo par src/position.js : une roue, puis la latitude et la longitude ; un message si elle est refusée ou introuvable.
- app.json : le nom « Urban Eye Elliot », et les phrases d'autorisation de l'appareil photo et de la position (pas de micro, pas de position permanente).
- Refus testés sur mon téléphone en retirant les autorisations à Expo Go : sans appareil photo, l'explication et un bouton ; sans position, la photo et « Position non relevée ». Pas d'écran blanc, pas d'erreur rouge.

### Ce que j'ai demandé à l'assistant

(Le but que je lui ai donné, pas le texte mot pour mot.)

- De lire la page de la séance 18 et de me guider exercice par exercice ; j'ai copié le code de la page moi-même.
- De changer le nom de l'application et d'installer expo-camera et expo-location avec npx expo install.
- De comprendre pourquoi Expo Go affichait « Something went wrong » au scan du QR code.

### Ce que j'ai corrigé ou refusé, et pourquoi

- « Something went wrong » dans Expo Go : mon code se construisait sans erreur, mais expo et expo-router n'avaient pas les versions attendues par le SDK (expo-doctor). L'assistant a lancé npx expo install --fix ; j'ai relancé avec npx expo start --clear et rescanné le QR code.

### Ce que je ne sais pas encore expliquer

- À quoi sert useRef, et pourquoi on écrit appareil.current.takePictureAsync().
- Pourquoi le déclencheur est posé après CameraView et pas dedans.
- La différence entre les états de la position : recherche, ok, refusee, erreur.


## Mercredi 2 décembre 2026 - Jalon 6, côté serveur : recevoir une capture (rattrapage de la séance 17)

### Ce que mon serveur fait de plus qu'au début de la séance

- api.php accepte POST : une capture en JSON, photo comprise (en base64), avec la clé dans l'en-tête X-Cle.
- Sans clé ou avec une mauvaise : 401. Pas de titre, catégorie inconnue ou latitude 99 : 422. Une « photo » qui n'est pas une image : 415. Un corps qui n'est pas du JSON : 400. PUT : 405.
- Une capture valide : 201, la capture créée en réponse, signée Elliot, avec la date du jour ; sans position, elle est acceptée (lat et lng à null).
- La photo est enregistrée dans photos/ sous un nom tiré au hasard (ex. 6b37eb3d58cc5af8.jpg) ; photos/.htaccess y interdit tout programme (403).
- En ligne : le test 7 a donné 201, « Mon premier envoi » est en tête de la liste et s'ouvre dans l'application avec sa photo. identifiants.php en ligne donne une page blanche.
- SECURITE.md à la racine du dépôt : 9 points sur 10 cochés, chacun avec sa preuve.

### Ce que j'ai demandé à l'assistant

(Le but que je lui ai donné, pas le texte mot pour mot.)

- De lire la page de la séance 17 et de me guider exercice par exercice ; j'ai copié le code de la page moi-même, et choisi ma clé sans la lui donner.
- De dézipper le kit et de lancer les tests de refus en local (il lit la clé dans le fichier sans l'afficher).
- De vérifier la mise en ligne sans la clé (OPTIONS, photos/, identifiants.php, test 1 sans clé).
- De rassembler les preuves de SECURITE.md, puis de copier le serveur dans serveur/ et de compléter ce journal.

### Ce que j'ai corrigé ou refusé, et pourquoi

- $auteur valait encore 'prenom' dans identifiants.php : corrigé en Elliot, sinon toutes mes captures auraient été signées « prenom ».
- J'avais dit « c bon » alors qu'api.php était encore la version de l'exercice 2 : j'ai recollé le fichier de l'exercice 4 et enregistré.
- J'ai sauté le fichier de l'exercice 3 : celui de l'exercice 4 le contient, et son test 201 aurait créé une capture avec l'image de démonstration.
- L'assistant n'a pas lancé le test 7 en ligne avec ma vraie clé : je l'ai lancé moi-même, une seule fois (les refus se testent en local). L'envoi FTP aussi, avec mon mot de passe ; la copie d'identifiants.php sur mon Bureau est supprimée.
- SECURITE.md : deux numéros de ligne faux (position et nom du fichier), corrigés. Le point 2 reste décoché jusqu'à AMM 19 (la clé dans le .env de l'application). Le point 10 est coché, mais l'adresse en http répond aussi, sans redirection vers https.

### Ce que je ne sais pas encore expliquer

- Pourquoi la clé du modèle (remplacez-par-votre-phrase-secrete) est refusée même quand on l'envoie exactement.
- Pourquoi la catégorie est vérifiée par une liste blanche (in_array) plutôt qu'en interdisant des valeurs.
- Pourquoi une capture sans position est acceptée, mais pas une latitude de 99.
- Pourquoi on lit le type de la photo avec finfo au lieu de croire « data:image/jpeg ».


## Mercredi 2 décembre 2026 - Jalon 6 : envoyer une capture (rattrapage de la séance 19 d'AMM)

### Ce que mon application fait de plus qu'au début de la séance

- L'adresse du serveur et la clé sont dans .env (EXPO_PUBLIC_API_URL, EXPO_PUBLIC_CLE_API), que Git ignore ; api.js les lit par process.env.
- Sous la photo et la position : un formulaire, avec titre, une catégorie parmi les quatre de theme.js et un lieu facultatif. « Envoyer » reste grisé tant que le titre ou la catégorie manque.
- « Envoyer » envoie la capture et sa photo (base64, qualité 0,5) à mon serveur en ligne, avec la clé dans X-Cle : une roue dans le bouton, puis retour à la grille.
- La grille se recharge à chaque retour (useFocusEffect) : la capture envoyée apparaît en tête, datée d'aujourd'hui.
- En mode avion : un message au-dessus du bouton, le formulaire reste rempli ; sans le mode avion, le même bouton envoie la capture sans rien retaper.
- SECURITE.md : le point 2 est coché (la clé de l'application dans .env).

### Ce que j'ai demandé à l'assistant

(Le but que je lui ai donné, pas le texte mot pour mot.)

- De lire la page de la séance 19 et de me guider exercice par exercice ; j'ai copié le code de la page moi-même, et écrit ma clé dans .env moi-même.
- De vérifier, sans afficher la clé, que .env est bien formé et ignoré par Git, et que l'application se construit.
- De relire nouvelle.js, api.js et index.js après moi, de vérifier mes captures en ligne, et de compléter ce journal.

### Ce que j'ai corrigé ou refusé, et pourquoi

- J'avais créé .env sans ajouter la ligne .env dans .gitignore : git status montrait « ?? .env ». L'assistant l'a ajoutée avant tout commit, sinon ma clé serait partie sur GitHub.
- api.js : je ne savais pas quelles lignes remplacer ; seules l'ancienne ligne BASE et son commentaire changent.
- index.js : j'avais collé le nouveau charger sans reessayer ni useFocusEffect (la grille aurait tourné à l'infini), puis écrit « ressayer » et « reesayer » au lieu de « reessayer ». La construction ne voit pas ces fautes : l'application aurait planté au premier « Réessayer ».
- Mes captures de test (Pc, Pc2, Mon premier envoi) sont en ligne ; Pc et Pc2 portent la position exacte où je les ai prises, et l'API est publique : à supprimer avant la remise, et les vraies captures se prennent dehors.

### Ce que je ne sais pas encore expliquer

- À quoi servent value et onChangeText ensemble, et ce qui se passerait sans onChangeText.
- Pourquoi useEffect avec [] ne recharge pas la grille au retour, et useFocusEffect oui.
- Pourquoi useCallback est obligatoire autour de la fonction de useFocusEffect.
- Pourquoi la clé n'est pas un vrai secret, même dans .env (le préfixe EXPO_PUBLIC_).


## Mardi 8 décembre 2026 - Ma fiche personnelle : pochoirs, tri par titre, champ forme

### Ce que mon application fait de plus qu'au début de la séance

- Une cinquième catégorie, pochoirs (fond #e3b1b1, encre #3b3b3b : contraste d'environ 6 pour 1), dans theme.js. Elle apparaît seule dans les filtres et dans le formulaire d'envoi, qui lisent tous les deux la liste des catégories dans theme.js.
- Mon serveur accepte pochoirs et refuse la catégorie d'un autre étudiant (affiches : 422), en local et en ligne.
- La liste arrive triée par titre, de A à Z : ORDER BY titre ASC, id DESC (id départage deux captures au même titre).
- Un champ forme (rond, ovale, rectangle, libre) :
  - une colonne forme, VARCHAR(10), libre par défaut, dans ma base locale et en ligne ;
  - l'API la renvoie dans chaque capture ($colonnes et mettre_en_forme) ;
  - le serveur la lit, la refuse si elle est absente ou hors de la liste (422) et l'enregistre par la requête préparée (:forme) ;
  - l'écran d'envoi la fait choisir (quatre boutons sous les catégories ; « Envoyer » reste grisé sans forme) et api.js l'envoie ;
  - la fiche affiche « Forme : … ».
- Mon serveur en ligne se met à jour depuis mon île myDevBoard (ile envoyer), sans jamais envoyer identifiants.php, photos/, base/ ni supabase/.

### Ce que j'ai demandé à l'assistant

(Le but que je lui ai donné, pas le texte mot pour mot.)

- De relire la page « Urban Eye : ce qui est attendu » et la consigne de remise, et de vérifier qu'aucun secret n'est dans l'historique de mon dépôt.
- De préparer cle.txt (adresse du dépôt et clé, hors du dépôt) pour le devoir Teams, sans afficher la clé.
- De me guider contrainte par contrainte. J'ai tapé les modifications moi-même. Pour les boutons de forme, il m'a donné le bloc des catégories adapté, avec deux trous que j'ai remplis (forme et setForme) ; il a ensuite réaligné ce bloc.
- De tester chaque étape en local, puis en ligne, de mettre le serveur en ligne et de commiter.

### Ce que j'ai corrigé ou refusé, et pourquoi

- theme.js : j'avais écrit porchoir au lieu de pochoirs, la valeur exacte de ma fiche, et forme: rond sans guillemets. L'application aurait planté au démarrage (« rond is not defined »).
- J'ai modifié la copie du serveur dans le dépôt au lieu de celle de XAMPP. Depuis, je modifie toujours serveur/api/api.php, et il est recopié dans XAMPP avant chaque test.
- Le tri : j'ai d'abord répondu DESC, qui trie de Z à A. De A à Z, c'est ASC.
- La liste blanche des formes : j'avais mis rond, carré, triangle, en confondant avec les pastilles de theme.js. Corrigé en rond, ovale, rectangle, libre.
- La colonne forme a été ajoutée en ligne AVANT d'envoyer le nouvel api.php : sinon la liste en ligne serait tombée en panne.
- La capture de test créée en local (201, forme ovale) a été supprimée juste après, avec sa photo.

### Ce que je ne sais pas encore expliquer

- Pourquoi le ...c de traduire, dans api.js, suffit à faire arriver forme jusqu'à la fiche.
- Ce que fait .map dans le bloc des boutons, et pourquoi chaque bouton a besoin d'une key.
- Pourquoi ajouter une colonne avec une valeur par défaut ne casse pas l'ancien api.php.

## Samedi 12 décembre 2026 - Ma direction artistique, le build Android et la carte web (rattrapage des séances 20 et 21 d'AMM et de la séance 19 de NT)

### Ce que mon projet fait à la fin de la séance

- Mon dépôt GitHub est public : le professeur peut le lire sans invitation.
- Ma direction artistique « there. », tirée de mon fichier Figma :
  - theme.js reprend les variables du Figma : fond #171717, surface #1d1d1c, texte #f1ead8, texte doux #8a8478 ; stickers #ff4d9d, enseignes #ffd000, graff #2e5bff (encre blanche), wtf #6dff3a, et pochoirs #ff7a1a, qui remplace le rose pâle du 8 décembre ;
  - deux polices, Bricolage Grotesque (titres en ExtraBold, texte en Regular) et Space Mono Bold (étiquettes), chargées par useFonts dans app/_layout.js : l'écran de démarrage reste affiché tant qu'elles ne sont pas prêtes ;
  - le logo « there. » en image dans l'en-tête (EnTete.js), à la place du nom écrit ;
  - l'icône, l'icône adaptative Android (avant-plan et version monochrome sur fond #171717), l'écran de démarrage et le favicon viennent du symbole de ma charte ; l'application s'appelle « there ».
- Mon application est installée sur mon téléphone Android sans Expo Go : version 3 (1.0.0), construite par EAS, déposée dans la Play Console et publiée en test interne. Le lien de test est dans REMISE.md.
- Le test de l'application installée (exercice 6 de la séance 21) : icône, nom et écran de démarrage à moi, grille avec mes polices, fiche avec photo, texte et date, demande de l'appareil photo puis de la position avec mes phrases, et en mode avion un message sans plantage. Tout est bon.
- La carte web, en ligne à https://elliot.techniques-graphiques.be/carte/ :
  - Leaflet 1.9.4, chargé avec ses empreintes integrity ;
  - un fond OpenStreetMap assombri par un filtre CSS, pour aller avec ma DA ;
  - un repère par capture, avec la couleur et la forme (rond ou carré) de sa catégorie, pochoirs compris ;
  - une bulle par repère : vignette, titre, catégorie, lieu, date ;
  - les captures sans position sont écartées avec un message (« 2 capture(s) sans position ») et la carte se cadre seule sur les repères.
- La base en ligne est propre : j'ai supprimé les 4 captures de test (Pc, Pc2, Pc3, Mon premier envoi) et leurs photos. Il reste 10 captures, dont 8 avec une position.
- REMISE.md est rempli : backend, carte web, build.
- Pas encore de vraie capture de pochoirs : je les fais depuis l'application installée avant la remise.

### Ce que j'ai demandé à l'assistant

(Le but que je lui ai donné, pas le texte mot pour mot.)

- De faire le point sur ce qui restait à partir des pages de conduite d'AMM et de NT, et de me dire s'il valait mieux inviter le professeur ou rendre le dépôt public.
- De me guider exercice par exercice pour la DA à partir de mon Figma, en me disant quoi mettre et où. J'ai tapé moi-même theme.js, _layout.js, EnTete.js et app.json.
- D'exporter le logo du Figma et de fabriquer les images de l'application (icône, icône adaptative, monochrome, écran de démarrage, favicon). Il les a générées par un script, qui retire aussi le fond #171717 que Figma met dans ses exports.
- De lancer npx expo lint : il a créé eslint.config.js.
- De lire le journal du build qui avait échoué et de m'en expliquer la cause.
- De me guider pour les exercices 1 à 4 de la carte et de vérifier les empreintes integrity de Leaflet.
- Dans la Play Console : d'écrire la note de version, de publier la version en test interne, de récupérer le lien de test, puis de trouver pourquoi mon téléphone ne trouvait pas l'application.
- De mettre la carte en ligne avec mon île (essai à blanc d'abord, puis envoi), de vérifier l'API et la carte en ligne, et de relire REMISE.md.

### Ce que j'ai corrigé ou refusé, et pourquoi

- Le texte doux du Figma (#7d786d) n'a qu'un contraste de 4,08 pour 1 sur mon fond, sous le minimum de 4,5. Je l'ai remplacé par #8a8478 : 4,83 sur le fond et 4,54 sur la surface. Sur le bleu du graff, l'encre est blanche (5,18 pour 1) et non noire.
- « Text strings must be rendered within a <Text> » : j'avais laissé </SafeAreaView> sur la même ligne que <StatusBar />, avec des espaces entre les deux, et ces espaces devenaient du texte. Je l'ai remis sur sa propre ligne.
- Dans _layout.js, j'avais remplacé la mauvaise ligne en recopiant le code du cours : le fichier importait la police Inter, qui n'est pas installée, et plus le thème. Corrigé.
- Dans app.json, en remplaçant le bloc expo-splash-screen, j'avais effacé la fin des plugins et tout le bloc extra, avec le projectId. Le JSON était invalide et le build n'aurait plus été lié au projet de la classe. L'assistant l'a réparé et a remis le projectId.
- J'avais collé deux fois la commande eas build : « Flag --platform can only be specified once ». Relancée une seule fois.
- Le premier build a échoué dans Gradle : le nom de l'application « there. » devient le nom du projet Android, qui ne peut pas finir par un point. L'application s'appelle maintenant « there » ; le logo garde son point.
- Carte : plusieurs fois, mes fichiers n'étaient pas enregistrés dans VS Code (balises Leaflet sans integrity, une ligne L.marker en trop avant afficher) et le navigateur montrait l'ancienne version.
- Carte : j'avais mis la couleur d'encre sur .bulle__lieu au lieu de .pastille, parce que l'assistant m'avait donné un mauvais numéro de ligne. Corrigé.
- Le Play Store disait « Élément introuvable » : mon téléphone utilisait un autre compte Google que celui que le professeur a invité. J'ai accepté l'invitation avec le bon compte, puis j'ai cliqué sur Installer depuis le PC en choisissant mon téléphone.
- La mise en ligne de la carte : j'ai exclu le dossier exemple du kit, inutile en ligne. Le premier envoi a été refusé (erreur 550) parce que le dossier /carte n'existait pas sur le serveur : je l'ai créé.
- Les captures de test ont été supprimées avant la remise : Pc et Pc2 contenaient ma vraie position.
- J'avais nommé Remise.md : renommé en REMISE.md, le nom exact attendu.
- Reste à corriger : npx expo lint signale 6 apostrophes droites dans le texte de nouvelle.js.

### Ce que je ne sais pas encore expliquer

- Pourquoi SplashScreen.preventAutoHideAsync() est appelé en dehors du composant, et ce qui se passe si une police ne se charge pas.
- Comment le filtre invert(1) hue-rotate(180deg) assombrit les tuiles sans changer les couleurs de mes repères.
- Ce que vérifie exactement l'attribut integrity sur les fichiers de Leaflet, et ce qui arrive si le fichier change.
- Pourquoi fitBounds a besoin d'un featureGroup pour cadrer tous les repères.

## Dimanche 13 décembre 2026 - Avant la remise (rattrapage de la séance 20 de NT)

### Ce que mon dépôt contient à la fin de la séance

- Une vérification complète avant la remise, point par point, avec la page des attendus et les séances 20 de NT et 18 d'AMM :
  - le dépôt est public, main est à jour sur GitHub, et REMISE.md, PILOTAGE.md, CLAUDE.md et SECURITE.md s'ouvrent sans être connecté ;
  - aucune clé ni aucun mot de passe dans le dépôt, ni dans son historique ;
  - un clone propre depuis GitHub, puis npm ci et un export Android et web : sans erreur. npx expo lint : 0 erreur ; npx expo-doctor : 20/20 ;
  - le serveur en ligne : la liste répond 200 en JSON, 10 captures triées par titre de A à Z ; ?id=99999 répond 404 en JSON, ?id=abc 400 ; toutes les images s'ouvrent ;
  - les demandes fausses sont refusées : sans clé 401, sans titre 422, catégorie affiches 422, forme carre 422, un fichier PHP déguisé en JPEG 415. Il y a toujours 10 captures après les tests : rien n'a été créé ;
  - la carte en ligne est identique à celle du dépôt.
- Mes phrases d'autorisation, avec le nom there : dans app.json pour l'appareil photo et la position, et sur l'écran de nouvelle.js avant la demande de l'appareil photo. Elles disent où part la photo et que la carte web est publique.
- theme.js : les commentaires sont à jour (cinq catégories, les polices de ma DA).
- Les 6 apostrophes droites de nouvelle.js signalées par le lint sont corrigées (le 12 décembre au soir).
- Ce qui manque, la catégorie pochoirs :
  - fait : sa couleur et son libellé dans theme.js, son étiquette dans les filtres, le serveur qui accepte pochoirs et refuse les catégories des autres (affiches : 422), la carte qui la connaît ;
  - manque : aucune capture de pochoirs dans la base, alors qu'il en faut au moins 2. Je n'ai pas pu aller photographier de vrais pochoirs avant la remise, et je n'ai pas voulu en inventer.
- Les captures 9 et 10 n'ont pas de position : la carte les écarte et l'annonce.
- Un build version 4 (build fadcda00, commit 3048051), avec mes phrases, publié en test interne dans la Play Console.

### Ce que j'ai demandé à l'assistant

- De vérifier tout ce qui est attendu, point par point, avec les pages du cours, et de me dire ce qui manque.
- De tester mon serveur en ligne avec des demandes fausses, sans rien créer. Il a lu la clé dans .env sans l'afficher.
- De vérifier que le projet s'installe sur une autre machine que la mienne : un clone propre depuis GitHub.
- Un plan, étape par étape, jusqu'à la remise.
- De me proposer des phrases d'autorisation : il m'en a proposé deux par endroit. J'ai choisi les miennes et je les ai tapées.
- De vérifier, dans la liste des builds EAS, lequel était le mien.
- D'écrire cette entrée à partir de ce que nous avons fait. Je l'ai relue.

### Ce que j'ai corrigé ou refusé, et pourquoi

- Mes phrases d'autorisation étaient encore celles du cours, mot pour mot, avec « Urban Eye » alors que mon application s'appelle there. L'entrée du 12 décembre dit « avec mes phrases » : c'était faux. J'avais d'abord seulement remplacé « Urban Eye » par « there » ; l'assistant m'a fait remarquer que la phrase restait celle du prof, et je les ai réécrites.
- Dans nouvelle.js, j'avais laissé </Text> au bout de la ligne de ma phrase, après 8 espaces. En JSX, ces espaces restent dans le texte, et la phrase centrée se décale. C'est le même piège que le 12 décembre. Remis sur sa propre ligne.
- Les commentaires de theme.js parlaient encore de « quatre catégories » et de polices « vides pour l'instant ».
- Les pochoirs : l'assistant m'a proposé d'en fabriquer un en papier découpé et de l'envoyer sans position, pour ne pas publier mon adresse. J'ai choisi de ne pas le faire, et de l'écrire ici plutôt que d'envoyer de fausses captures.
- Le projet EAS est partagé par toute la classe : le build le plus récent de la liste était celui d'une autre étudiante (package be.heff.urbaneye.maeli). J'ai déposé le mien, fadcda00, avec le package be.heff.urbaneye.elliot et la version 4.
- cle.txt n'est pas dans .gitignore : je le crée hors du dossier du projet, pour qu'un git add . ne publie jamais ma clé.

### Ce que je ne sais pas encore expliquer

- Pourquoi, en JSX, les espaces avant </Text> restent dans le texte, alors que le retour à la ligne et les espaces du début de la ligne disparaissent.
- Pourquoi, sur Android, la fenêtre d'autorisation n'affiche pas les phrases d'app.json, et où elles servent vraiment.