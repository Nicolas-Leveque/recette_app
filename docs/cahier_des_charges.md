#Application mobile de recettes personnalisées

## 🎯 1. Objectif du projet

Développer une application mobile cross-platform (iOS & Android) permettant aux utilisateurs de :

Trouver des recettes adaptées à leurs ingrédients disponibles.

Créer et sauvegarder leurs propres recettes.

Générer automatiquement une liste de courses.

Personnaliser leur expérience (préférences alimentaires, allergies, régimes).

## 👤 2. Public cible

Étudiants, familles, personnes pressées cherchant à cuisiner avec ce qu’ils ont déjà.

Utilisateurs souhaitant un outil simple, sans publicité intrusive.

## 📲 3. Fonctionnalités principales

### A. Authentification & profil utilisateur

Connexion/inscription (email + mot de passe, ou Google/Apple).

Création d’un profil avec préférences (végétarien, sans gluten, halal, etc.).

Synchronisation des données entre appareils.

### B. Recherche intelligente

Recherche de recettes par ingrédients disponibles.

Recherche par mots-clés ou catégories (petit-déjeuner, rapide, healthy, dessert).

Filtre par régime/allergies.

### C. Gestion des recettes

Sauvegarde des recettes préférées.

Ajout de recettes personnelles (titre, photo, ingrédients, étapes).

Possibilité de noter/commenter une recette.

### D. Liste de courses

Génération automatique d’une liste de courses à partir de recettes sélectionnées.

Marquer les ingrédients comme “achetés”.

Export/partage de la liste (WhatsApp, SMS, mail).

### E. Notifications

Rappel pour cuisiner une recette planifiée.

Suggestion quotidienne de recette (“Aujourd’hui essayez ceci”).

## 🎨 4. Design & UX

Interface simple, épurée, inspirée de Material Design 3 (Flutter).

Navigation par bottom navigation bar :

Accueil (suggestions de recettes)

Recherche

Mes recettes

Liste de courses

Profil

Intégration d’illustrations et de photos attrayantes.

## 🛠️ 5. Stack technique

Framework : Flutter (Dart).

Base de données :

Firebase Firestore (recettes publiques + comptes utilisateurs).

Hive/SQLite pour le stockage offline.

Authentification : Firebase Auth (email, Google, Apple ID).

Stockage fichiers : Firebase Storage (photos de recettes).

API externe (optionnel) : Spoonacular API ou Edamam API pour enrichir la base de recettes.

Notifications : Firebase Cloud Messaging / Flutter Local Notifications.

## 📈 6. Roadmap (MVP → version avancée)

MVP (version 1)

Inscription/connexion.

Recherche par ingrédients.

Consultation de recettes avec étapes + images.

Sauvegarde de recettes en favoris.

Liste de courses basique.

Version avancée

Ajout de recettes personnelles avec photo.

Planificateur de menus sur plusieurs jours.

Partage de recettes entre amis.

Mode hors-ligne (accès aux recettes déjà vues).

Intelligence artificielle pour générer des recettes avec les ingrédients.

## 📊 7. Monétisation possible

Freemium : fonctionnalités de base gratuites, version premium pour :

Planification avancée des repas.

Accès à un catalogue de recettes premium.

Suppression de pubs.

Publicité légère (interstitielle ou native).

Partenariats avec marques alimentaires ou e-commerce (Drive/supermarchés).
