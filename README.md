# Chess Academy V1

## Tester immédiatement
Ouvrir `index.html` dans Chrome, Edge ou Firefox. Aucun paquet à installer. Les coups et statistiques sont sauvegardés dans le navigateur (localStorage). Avec un fichier local, le comportement de la sauvegarde varie selon le navigateur ; ne pas déplacer le fichier et exporter régulièrement le JSON. Les exemples Colle et Caro-Kann sont illustratifs et modifiables. Utiliser deux clics : pièce, puis case.

## Mettre en ligne avec GitHub Pages
1. Créer un compte GitHub si nécessaire et un nouveau dépôt public `chess-academy` : https://github.com/new
2. Ajouter `index.html` à la racine du dépôt (Add file > Upload files > Commit changes). Le fichier HTML est autonome. Ne jamais déposer un export JSON privé ou une clé secrète dans le dépôt public.
3. Settings > Pages > Build and deployment > Source : Deploy from a branch. Sélectionner `main`, `/ (root)`, Save.
4. Ouvrir l'adresse affichée dans Pages, en général `https://<pseudo>.github.io/chess-academy/`. Le site est public, mais les données locales et les sauvegardes cloud autorisées sont privées. L'URL exacte n'existe qu'après publication.
Documentation : https://docs.github.com/fr/pages/getting-started-with-github-pages/creating-a-github-pages-site

## Sauvegarde entre PC et téléphone (optionnel)
1. Créer un projet Supabase : https://supabase.com/dashboard
2. SQL Editor > New query : coller et exécuter le contenu de `supabase.sql` une fois. Les règles RLS isolent les données de chaque utilisateur authentifié.
3. Authentication > Users : créer un utilisateur e-mail/mot de passe dans le tableau de bord (confirmer l'utilisateur si nécessaire). Ne pas partager le mot de passe.
4. Copier l'URL de projet et la clé publique publishable (ou ancienne clé anon). Ne jamais utiliser la clé secrète ni service_role.
5. Dans le site, Sauvegarde > renseigner les paramètres > Enregistrer > Se connecter. Envoyer la sauvegarde vers le cloud sur le PC. Sur le téléphone, configurer le même projet, se connecter, puis restaurer depuis le cloud.
6. Avant de modifier sur un autre appareil, restaurer la dernière version, puis envoyer après les modifications. La V1 utilise une copie complète avec confirmation d'écrasement, pas une fusion automatique. Connexion à refaire après rechargement. Exporter aussi des sauvegardes JSON régulièrement.

## Limites
Pas de Stockfish, import PGN ou API Chess.com dans cette version. Répétition pondérée par erreurs et récence, pas un calendrier de répétition espacée complet. Le moteur de règles intégré ne gère pas les nulles réglementaires (répétition, 50 coups) ; les coups usuels, roque, prise en passant, promotion et échec sont pris en charge. La configuration Supabase nécessite un véritable projet et n'a pas été testée contre un serveur réel. Les données locales restent disponibles en cas de panne du service.
