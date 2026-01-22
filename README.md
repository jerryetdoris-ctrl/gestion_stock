# gestion_stock

📦 Gestion de Stock D-CLIC - Rapport de Projet


📝 Présentation du Projet
Cette application mobile, développée avec Flutter, permet une gestion optimisée et sécurisée des stocks d'un entrepôt ou une entreprise. Elle a été conçue pour répondre aux besoins de clarté, de mobilité et de fiabilité des données.
Fonctionnalités Clés :
  Sécurité : Écran de connexion avec identifiants sécurisés (admin / 1234).
 Tableau de Bord : Vue d'ensemble avec statistiques globales et compteurs en temps réel par rubrique.
 Multi-rubriques : Gestion indépendante pour l'Électronique, la Bureautique, le Matériel et les Consommables.
Persistance des données : Utilisation de SQLite pour un stockage local permanent.
Gestion CRUD : Possibilité d'ajouter, modifier et supprimer des articles avec confirmation.


🏗️ Architecture Technique
L'application suit une architecture modulaire pour une meilleure maintenance :
 models/ : Définit la structure des données (Product).
 services/ : Contient DBHelper pour toute la logique de base de données.
 screens/ : Contient les différentes interfaces (Login, Home, Inventory).


🎨 Design et Ergonomie (UX/UI)
 Navigation : Utilisation de rubriques centrées sous forme de cartes interactives.
Feedback Utilisateur : Boîtes de dialogue de confirmation pour les actions critiques (Suppression/Sortie).
 Identifiants de test : Pour faciliter l'évaluation, une zone de suggestion est intégrée à l'écran de connexion.
Éco-conception : Optimisation des performances avec l'utilisation de widgets const pour réduire la consommation d'énergie du processeur.


🛠️ Guide d'Installation
 Prérequis : Avoir Flutter et Dart installés.
Clonage : Copier les fichiers dans votre dossier de projet.
 Dépendances : Lancer la commande suivante dans le terminal :
   
   flutter pub get

   Exécution :
      flutter run

🚀 Perspectives d'Évolution
 Ajout d'un lecteur de code-barres pour scanner les articles.
Exportation de l'inventaire au format PDF ou Excel.
Synchronisation des données sur le Cloud (Firebase).
Note pour le Jury:

 Cette application a été réalisée dans le cadre de la formation D-CLIC. Elle démontre la capacité à lier une interface utilisateur complexe à une base de données relationnelle locale tout en respectant les standards de design modernes.

