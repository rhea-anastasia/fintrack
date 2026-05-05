╔══════════════════════════════════════════════════╗
║     FinTrack PWA — Installation complète         ║
║     Données synchronisées sur tous tes appareils ║
╚══════════════════════════════════════════════════╝

═══════════════════════════════════════════════════
 ÉTAPE 1 — Créer la base de données Supabase
═══════════════════════════════════════════════════

1. Va sur https://supabase.com → "Start your project"
2. Connecte-toi avec GitHub ou email
3. "New project" — Région : Europe West (Frankfurt)
4. Attends 1-2 min que le projet démarre
5. SQL Editor → New query
6. Copie-colle tout le contenu de supabase-schema.sql
7. Clique "Run" → "Success. No rows returned" = OK

═══════════════════════════════════════════════════
 ÉTAPE 2 — Récupérer tes clés API Supabase
═══════════════════════════════════════════════════

Settings > API → copie :
  • Project URL  (https://xxxx.supabase.co)
  • anon / public key  (eyJ...)

═══════════════════════════════════════════════════
 ÉTAPE 3 — Configurer index.html
═══════════════════════════════════════════════════

Ouvre index.html dans un éditeur de texte.
Cherche et remplace :

  const SUPABASE_URL = 'VOTRE_URL';
  const SUPABASE_ANON_KEY = 'VOTRE_CLE';

Par tes vraies valeurs. Sauvegarde.

═══════════════════════════════════════════════════
 ÉTAPE 4 — Déployer sur Netlify
═══════════════════════════════════════════════════

1. https://app.netlify.com/drop
2. Glisse-dépose CE DOSSIER entier
3. URL HTTPS obtenue → ex: amazing-name-123.netlify.app

═══════════════════════════════════════════════════
 ÉTAPE 5 — Installer sur téléphone
═══════════════════════════════════════════════════

iPhone (Safari) : Partager → "Sur l'écran d'accueil"
Android (Chrome) : Menu ⋮ → "Installer l'application"

═══════════════════════════════════════════════════
 MULTI-APPAREILS
═══════════════════════════════════════════════════

Même URL + même email/mdp = mêmes données partout.
Fonctionne aussi hors ligne (cache local).

═══════════════════════════════════════════════════
 SÉCURITÉ
═══════════════════════════════════════════════════

✅ HTTPS Netlify
✅ Auth email/mot de passe Supabase
✅ Row Level Security : tes données = invisibles aux autres
✅ Clé anon publique par conception (sécurisée via RLS)
✅ Cache offline local
✅ Export JSON sauvegarde manuelle

