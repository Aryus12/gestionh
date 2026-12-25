# H & H Gestion — Application à Administrateur Unique

Application Next.js / TypeScript reliée au projet Supabase `egwtzdolnaccnizqlmkc` (eu-west-1).

**Cette version est configurée pour un seul administrateur** qui possède tous les droits sur l'application.

## PWA (Progressive Web App)

Cette application est une PWA qui peut être installée sur mobile et desktop :
- Installation sur mobile via le navigateur (Chrome, Edge, Safari)
- Fonctionne hors ligne après le premier chargement
- Apparence native avec icône personnalisée
- Mise à jour automatique en arrière-plan

## Démarrage local
1. Installer Node.js 22 LTS.
2. Ouvrir ce dossier dans un terminal.
3. Exécuter `npm install`.
4. Exécuter `npm run dev`.
5. Ouvrir `http://localhost:3000`.

Le fichier `.env.local` fourni contient uniquement l'URL Supabase et une clé **publishable** destinée au navigateur. Aucune clé `service_role` n'est incluse.

## Configuration de l'administrateur unique

### Étape 1 : Créer le compte administrateur via Supabase Dashboard
Cette application n'autorise pas les inscriptions publiques. Le compte administrateur doit être créé directement dans le Supabase Dashboard :

1. Connectez-vous à [Supabase Dashboard](https://supabase.com/dashboard)
2. Sélectionnez le projet `egwtzdolnaccnizqlmkc`
3. Allez dans **Authentication** > **Users**
4. Cliquez sur **Add user** > **Create new user**
5. Entrez l'adresse e-mail et le mot de passe de l'administrateur
6. Cochez **Auto Confirm User** pour éviter la confirmation par e-mail
7. Cliquez sur **Create user**

### Étape 2 : Appliquer la migration RLS simplifiée
IMPORTANT : Avant de tester l'application, vous devez appliquer la migration qui simplifie les politiques RLS :

1. Dans Supabase Dashboard, allez dans **SQL Editor**
2. Copiez le contenu du fichier `supabase/migrations/20261224010500_simplified_rls_for_admin.sql`
3. Collez-le dans l'éditeur SQL
4. Cliquez sur **Run** pour exécuter

Cette migration permet aux utilisateurs authentifiés d'accéder à toutes les données (l'accès est contrôlé par Supabase Auth).

### Étape 3 : Désactiver les inscriptions publiques (important)
Pour empêcher toute création de compte non autorisée :

1. Dans Supabase Dashboard, allez dans **Authentication** > **Providers** > **Email**
2. Désactivez l'option **Enable Email signups**
3. Seul l'administrateur créé via le Dashboard pourra se connecter

## Structure de l'application

### Modules accessibles à l'administrateur
- **Tableau de bord** : Chiffre d'affaires, ventes, stock, alertes
- **Produits** : Catalogue, prix, stocks, archivage
- **Catégories** : Classification des produits
- **Fournisseurs** : Gestion des fournisseurs
- **Clients** : Fichier client
- **Ventes & caisse** : Enregistrement des ventes
- **Entrées de stock** : Réception de marchandise
- **Sorties de stock** : Perte, casse, péremption
- **Dépenses** : Suivi des charges
- **Finances** : Vue d'ensemble financière
- **Rapports** : Ventes, stocks, dépenses
- **Journal d'activité** : Traçabilité des opérations
- **Paramètres boutique** : Configuration de l'entreprise

### Sécurité
- Un seul compte autorisé : **ADMIN**
- Politiques RLS (Row Level Security) sur toutes les tables
- Seuls les utilisateurs authentifiés peuvent accéder aux données
- L'accès est contrôlé via Supabase Auth (désactivez les inscriptions publiques)
- Audit trail dans la table `audit_logs`

### Migrations SQL
Les migrations suivantes ont été appliquées pour configurer le mode administrateur unique :
- `20261224010300_single_admin_rls_policies.sql` : Politiques RLS pour administrateur unique
- `20261224010400_disable_public_signup_and_cleanup.sql` : Nettoyage des fonctionnalités multi-utilisateurs

## Vérifications
```bash
npm run typecheck
npm run lint
npm run build
```

## Notes importantes
- Il n'existe qu'un seul rôle : **ADMIN**
- Le module "Utilisateurs & rôles" a été supprimé
- L'inscription publique est désactivée (à configurer dans Supabase Dashboard)
- Toutes les opérations sont tracées dans le journal d'activité
- Les données existantes sont conservées (produits, clients, ventes, etc.)
