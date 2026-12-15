# iOS Emulator Shell

Application SwiftUI reproduisant une **interface iOS de démonstration**. Ce projet n'émule pas le système iOS et ne peut pas exécuter arbitrairement les applications iPhone.

## Fonctions
- Écran d'accueil et icônes interactives.
- Réglages simulés, Notes temporaires, Fichiers de démonstration et navigateur factice.
- Interface SwiftUI pour iPhone et iPad.
- Compilation automatique par GitHub Actions et publication d'un IPA en artifact.

## Récupérer l'IPA
Ouvre **Actions → Build iOS IPA → dernier workflow réussi → Artifacts**.

L'IPA généré est **non signé** : il n'est pas installable directement sur un iPhone. Une installation réelle nécessite une signature Apple et un profil de provisioning valides. Configure les certificats uniquement dans GitHub Actions Secrets, jamais dans le dépôt ou dans le chat.

Les réglages, fichiers et apps affichés sont des simulations et ne modifient pas le système iOS.
