// Urban Eye : votre direction artistique, en un seul endroit.
// Les composants lisent leurs couleurs, leurs polices et leurs espacements ICI,
// jamais en dur. Changer une valeur ici change toute l'application.

// ==========================================
// LES COULEURS
// ==========================================
export const couleurs = {
  fond: '#171717',      // le fond de l'écran
  surface: '#1d1d1c',   // le fond d'une carte
  texte: '#f1ead8',     // le texte principal
  texteDoux: '#8a8478', // le texte secondaire : le lieu, la date
  accent: '#f1ead8',    // la couleur de la marque : le filtre choisi, les détails
};

// ==========================================
// LES QUATRE CATÉGORIES
// couleur : le fond de la pastille ; encre : son texte ;
// forme : 'rond' ou 'carre'
// ==========================================
export const categories = {
  stickers: { label: 'Stickers', couleur: '#ff4d9d', encre: '#111111', forme: 'rond' },
  enseignes: { label: 'Enseignes', couleur: '#ffd000', encre: '#111111', forme: 'carre' },
  graff: { label: 'Graff', couleur: '#2e5bff', encre: '#ffffff', forme: 'rond' },
  wtf: { label: 'WTF', couleur: '#6dff3a', encre: '#111111', forme: 'carre' },
  pochoirs: { label: 'Pochoirs', couleur: '#ff7a1a', encre: '#111111', forme: 'rond' },
};

// ==========================================
// LES POLICES
// Vides pour l'instant : le téléphone utilise sa police système.
// Elles arrivent avec votre direction artistique : le nom exact de
// chaque police, tel que useFonts() la charge.
// ==========================================
export const polices = {
  titre: 'BricolageGrotesque_800ExtraBold',
  texte: 'BricolageGrotesque_400Regular',
  texteGras: 'SpaceMono_700Bold',
};

// ==========================================
// LES TAILLES, LES ESPACEMENTS, LES ARRONDIS
// ==========================================
export const tailles = {
  petit: 12,
  texte: 15,
  titre: 18,
  grand: 32,
};

export const espace = {
  s: 8,
  m: 16,
  l: 24,
};

export const rayon = 12;
