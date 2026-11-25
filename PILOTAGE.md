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
