import { useEffect } from 'react';
import { Stack } from 'expo-router';
import * as SplashScreen from 'expo-splash-screen';
import { useFonts, BricolageGrotesque_400Regular, BricolageGrotesque_800ExtraBold } from '@expo-google-fonts/bricolage-grotesque';
import { SpaceMono_700Bold } from '@expo-google-fonts/space-mono';
import { couleurs, polices } from '../src/theme';
// L'écran de démarrage reste affiché tant que les polices chargent
SplashScreen.preventAutoHideAsync();

// Le cadre de tous les écrans : une pile (Stack).
export default function Layout() {
  // Les polices : leurs noms ici sont ceux que theme.js utilisera
  const [policesChargees, erreurPolices] = useFonts({
    BricolageGrotesque_800ExtraBold,
    BricolageGrotesque_400Regular,
    SpaceMono_700Bold,
  });

  // Polices prêtes (ou impossibles à charger) : on retire l'écran de démarrage
  useEffect(() => {
    if (policesChargees || erreurPolices) {
      SplashScreen.hideAsync();
    }
  }, [policesChargees, erreurPolices]);

  // Rien à l'écran tant que les polices ne sont pas là
  if (!policesChargees && !erreurPolices) {
    return null;
  }

  return (
    <Stack
      screenOptions={{
        headerStyle: { backgroundColor: couleurs.fond },
        headerTintColor: couleurs.texte,
        headerTitleStyle: { fontFamily: polices.titre },
        headerShadowVisible: false,
        headerBackTitle: 'Captures',
      }}
    >
      <Stack.Screen name="index" options={{ headerShown: false }} />
      <Stack.Screen name="nouvelle" options={{ title: 'Nouvelle capture' }} />
    </Stack>
  );
}