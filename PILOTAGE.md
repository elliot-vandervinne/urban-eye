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