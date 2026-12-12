# AI Usage Log — Travel Explorer

**Project:** Travel Explorer  
**Student:** Ayoub Sassi  
**Academic year:** 2026/2027  
**AI tool used:** ChatGPT

This document records the significant uses of AI during the development of Travel Explorer.

## 1. Project Architecture and Flutter Setup

**What I asked:**  
Help me organize the Flutter project and understand the role of models, services, providers, screens, and widgets.

**What the AI produced:**  
An explanation of the recommended architecture and guidance for organizing the project files.

**What I reviewed or changed:**  
I created and organized the project structure, checked the imports, and tested the application to make sure the different components worked together.

## 2. REST Countries API Integration

**What I asked:**  
Help me connect the REST Countries v5 API and retrieve country information.

**What the AI produced:**  
A Country model, a CountryService implementation, JSON parsing guidance, and instructions for passing the API key securely using `--dart-define`.

**What I reviewed or changed:**  
I tested the API integration and checked that the application could retrieve and display country information. I verified that the API key was read using `String.fromEnvironment` rather than hardcoded in the source code.

## 3. State Management with Provider

**What I asked:**  
Help me implement Provider to manage countries, favorites, comparisons, and trips.

**What the AI produced:**  
Provider classes using `ChangeNotifier`, including methods for updating application state and notifying widgets.

**What I reviewed or changed:**  
I tested the interactions between screens and providers. I checked that favorite countries and planned trips remained available after restarting the application.

## 4. Weather API Integration

**What I asked:**  
Help me retrieve current weather information for a selected destination.

**What the AI produced:**  
A WeatherService using Open-Meteo, including geocoding and current weather requests.

**What I reviewed or changed:**  
I tested the weather feature and checked the displayed weather information.

## 5. My Trips and Local Persistence

**What I asked:**  
Help me implement trip creation, date selection, notes, deletion, and local storage.

**What the AI produced:**  
A TripProvider using SharedPreferences to save and retrieve trip information.

**What I reviewed or changed:**  
I tested adding and deleting trips, then restarted the application to verify persistence.

## 6. Country Comparison — Personal Twist

**What I asked:**  
Help me implement a feature that compares two selected countries.

**What the AI produced:**  
A ComparisonProvider and a comparison screen displaying information about two countries.

**What I reviewed or changed:**  
I tested selecting and deselecting countries, limiting the selection to two countries, and displaying their information side by side.

## 7. Debugging and Testing

**What I asked:**  
Help me understand and resolve Flutter errors, widget issues, and test failures.

**What the AI produced:**  
Explanations of error messages, code corrections, and guidance for writing a widget test.

**What was wrong or missing:**  
The original Flutter template test expected a counter application, while Travel Explorer uses multiple providers. The test therefore needed to be adapted to the actual application architecture.

**What I changed:**  
I replaced the default counter test with a widget test that provides the required providers and checks that the Explore screen launches. I ran `flutter test` and verified that the test passed.

## 8. Documentation and GitHub

**What I asked:**  
Help me prepare the project README and publish the application on GitHub.

**What the AI produced:**  
A README structure describing the application, features, technologies, project architecture, screenshots, installation, and execution instructions.

**What I reviewed or changed:**  
I added the documentation to the repository, checked that the screenshots appeared correctly, and committed and pushed the changes to GitHub.

---

## Personal Reflection

AI was used as a learning and development assistant throughout this project. Its suggestions were reviewed and tested during implementation.

I used the explanations to understand Flutter concepts, debug errors, organize the code, and improve the application.

I understand that I am responsible for the final code and must be able to explain and modify every part of the project during the oral defense.
## 2026-12-12 — Amélioration de l'architecture et de la comparaison

**1. Ce que j'ai demandé à l'IA**

J'ai demandé de m'aider à améliorer la gestion des pays avec Provider, à ajouter des informations supplémentaires pour la comparaison et à améliorer la gestion des erreurs de l'API.

**2. Ce que l'IA a proposé**

- Centraliser la recherche, le filtre par région et le tri dans `CountryProvider`.
- Ajouter la superficie et la devise dans le modèle `Country`.
- Adapter `CountryService` pour récupérer les nouveaux champs depuis REST Countries v5.
- Afficher les informations supplémentaires dans l'écran de comparaison.
- Améliorer les messages d'erreur de chargement.

**3. Ce que j'ai vérifié et adapté**

- J'ai intégré les modifications dans les fichiers concernés.
- J'ai vérifié que les informations de superficie et de devise s'affichent correctement.
- J'ai testé le fonctionnement de l'application.
- J'ai exécuté `flutter test` et les tests ont réussi.
- J'ai envoyé les modifications sur GitHub avec le commit `e9299d9`.

**4. Ce que j'ai appris**

J'ai mieux compris le rôle de Provider pour centraliser l'état de l'application et l'intérêt de séparer le modèle, le service et l'interface utilisateur.
## 2026-12-12 — Ajout de la météo dans Country Comparison

**1. Ce que j'ai demandé à l'IA**

J'ai demandé comment intégrer les données météorologiques dans la comparaison de deux pays.

**2. Ce que l'IA a proposé**

- Réutiliser le `WeatherService` existant.
- Transformer `ComparisonScreen` en `StatefulWidget`.
- Utiliser deux `FutureBuilder` pour afficher les données météo.
- Afficher la température, l'humidité et la vitesse du vent.

**3. Ce que j'ai vérifié et corrigé**

- J'ai corrigé un problème lié au contenu du fichier `weather_service.dart`.
- J'ai vérifié les imports du service dans les deux écrans.
- J'ai testé la comparaison de deux pays.
- J'ai exécuté `flutter analyze` et `flutter test`.
- Les erreurs de compilation ont disparu et les tests passent.

**4. Ce que j'ai appris**

J'ai compris comment réutiliser un service existant, gérer deux requêtes asynchrones et afficher leurs résultats avec `FutureBuilder`.