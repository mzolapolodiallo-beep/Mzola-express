# Dakar-Conakry Fret

Application web mobile-first de bourse de fret pour le corridor Sénégal–Guinée. Interface en français, optimisée pour les smartphones et les connexions à faible débit.

## Lancer en local

```bash
npm install
cp .env.example .env.local
npm run dev
```

L’application fonctionne en démonstration sans configuration distante et affiche six annonces ainsi que quatre disponibilités. Pour activer l’authentification Supabase, renseignez `VITE_SUPABASE_URL` et `VITE_SUPABASE_ANON_KEY` dans `.env.local`.

## Stack

React · TypeScript · Vite · Tailwind CSS · Lucide · Supabase Auth/PostgreSQL/Storage.

## Modules

- Bourse avec filtres, conversion XOF/GNF, contre-offres et contact WhatsApp.
- Publication d’offres et déclaration de camions en retour à vide.
- Espaces Transporteur, Chargeur et Administrateur.
- Écrans de flotte/KYC, missions et validation de livraison par OTP.
- Schéma SQL et politiques RLS dans `supabase/schema.sql`.

> Les annonces, disponibilités et validations visibles en mode démonstration sont conservées en mémoire dans le navigateur. Les clés Supabase sont nécessaires pour activer l’authentification; le schéma fournit les tables de persistance et les politiques de sécurité à déployer.
