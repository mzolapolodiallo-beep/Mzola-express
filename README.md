Astuce pour GitHub :** Lors de la création de votre dépôt sur `github.com`, cochez l'option **Private** (Privé) si vous souhaitez garder votre code source confidentiel pendant le développement, tout en pouvant le déployer gratuitement sur Vercel.# Mzola-express
Bourse de fret numérique temps réel dédiée au corridor Dakar – Conakry (Sénégal – Guinée) pour toutes catégories de transporteurs (1T à 40T+) : mise en relation directe, groupage (LTL) et camion complet (FTL), vérification KYC, conversion FCFA/GNF et suivi de livraison sécurisé par code OTP.
# 🚛 FretLink Corridor — Bourse de Fret Dakar – Conakry

**FretLink Corridor** est une plateforme web *mobile-first* (PWA) de mise en relation en temps réel entre **chargeurs** (expéditeurs, transitaires, commerçants, industriels) et **transporteurs routiers** (de l'utilitaire léger 1T au semi-remorque 40T+) sur le corridor **Sénégal – Guinée (Dakar – Conakry et villes intermédiaires)**.

L'objectif principal est d'éliminer les retours à vide, fluidifier le passage transfrontalier et sécuriser les transactions de fret en Afrique de l'Ouest.

---

## 🎯 Fonctionnalités principales

### 📦 Espace Chargeur (Expéditeur)
- **Publication rapide d'offres de fret :** Trajet (axe Nord via Tambacounda/Labé ou axe Sud via Ziguinchor/Boké), nature de la marchandise, poids/volume et type de véhicule requis.
- **Modes de chargement :** Gestion du **Camion complet (FTL)** et du **Groupage / Demi-charge (LTL)**.
- **Transparence douanière :** Indication claire du statut de la marchandise (*Dédouané*, *Sous douane TRIE*, *À dédouaner à la frontière*).
- **Sécurisation de la livraison :** Génération automatique d'un **code secret OTP à 4 chiffres** remis au destinataire pour valider la fin de mission.

### 🚚 Espace Transporteur (Chauffeur / Flotte)
- **Toutes catégories de véhicules :** Utilitaires légers (1–3,5T), Camions moyens (5–15T), Gros porteurs & Semi-remorques (20–40T+), Bennes, Plateaux, Porte-conteneurs et Frigorifiques.
- **Anti-retour à vide :** Déclaration de disponibilité d'un véhicule vide sur une ville et une date données.
- **Bourse en direct & Négociation :** Filtrage par ville de départ/arrivée, contre-offres tarifaires et contact direct via WhatsApp.
- **Badge « Transporteur Vérifié » (KYC) :** Dépôt et validation des documents obligatoires (Carte grise, Permis de conduire, Assurance Carte Brune CEDEAO).

### ⚙️ Espace Administrateur & Outils Régionaux
- **Conversion automatique multi-devises :** Affichage instantané des tarifs en **Franc CFA (XOF)** et **Franc Guinéen (GNF)**.
- **Validation KYC & Modération :** Contrôle des documents transporteurs et suivi des missions en cours.

---

## 🛠️ Stack Technique

- **Frontend :** React, TypeScript, Tailwind CSS, Lucide Icons (optimisé PWA & faible bande passante)
- **Backend & Base de données :** Supabase (PostgreSQL, Auth, Storage)
- **Déploiement :** Vercel / GitHub
- **Automatisations & Notifications :** Webhooks / Make.com / WhatsApp Business

---

## 🚀 Installation en local

1. **Cloner le dépôt :**
   ```bash
   git clone [https://github.com/votre-utilisateur/fretlink-corridor.git](https://github.com/votre-utilisateur/fretlink-corridor.git)
   cd fretlink-corridor
npm install
VITE_SUPABASE_URL=votre_url_supabase
VITE_SUPABASE_ANON_KEY=votre_cle_anon_supabase
npm run dev
Astuce pour GitHub :** Lors de la création de votre dépôt sur `github.com`, cochez l'option **Private** (Privé) si vous souhaitez garder votre code source confidentiel pendant le développement, tout en pouvant le déployer gratuitement sur Vercel.
https://dakar-conakry-fret-p-4rng.bolt.host
