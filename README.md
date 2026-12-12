# 🌍 Travel Explorer

A Flutter application that allows users to explore countries around the world, discover useful information, compare destinations, check weather conditions, and plan their trips.

## ✨ Features

- **Explore Countries:** Browse countries using the REST Countries v5 API.
- **Search:** Find countries by name in real time.
- **Filter by Region:** Filter countries by geographical region.
- **Sorting:** Sort countries by name or population, in ascending or descending order.
- **Country Details:** View flags, capitals, regions, population, and official names.
- **Favorites:** Save favorite countries locally.
- **Weather Information:** Display current weather conditions using Open-Meteo.
- **My Trips:** Add, view, and delete trips with destinations, dates, and notes.
- **Local Storage:** Keep favorites and trips saved using SharedPreferences.

## ⭐ Personal Twist: Country Comparison

Travel Explorer includes a country comparison feature that allows users to select two countries and compare them side by side.

The comparison displays:

- Country flags and names.
- Capitals and geographical regions.
- Population.
- Area in square kilometers.
- Currency.
- Official names and country codes.

This feature helps users evaluate different destinations and make more informed travel decisions.

## 🛠️ Technologies Used

- **Flutter & Dart** – Application development.
- **Provider** – State management.
- **REST Countries v5 API** – Country information.
- **Open-Meteo API** – Weather information.
- **SharedPreferences** – Local data persistence.
- **HTTP** – API requests.

## 📁 Project Structure

```text
lib/
├── main.dart
├── models/
│   └── country.dart
├── providers/
│   ├── country_provider.dart
│   ├── comparison_provider.dart
│   └── trip_provider.dart
├── screens/
│   ├── explore_screen.dart
│   ├── country_details_screen.dart
│   ├── my_trips_screen.dart
│   └── comparison_screen.dart
├── services/
│   ├── country_service.dart
│   └── weather_service.dart
└── widgets/
    └── country_card.dart

screenshots/
test/
```

## 📸 Screenshots

### Explore Countries
![Explore](screenshots/01_explore.PNG)

### Search and Filters
![Search and Filters](screenshots/02_search_filters.PNG)

### Country Details
![Country Details](screenshots/03_country_details.PNG)

### Favorites
![Favorites](screenshots/04_favorites.PNG)

### My Trips
![My Trips](screenshots/05_my_trips.PNG)

### Country Comparison
![Country Comparison](screenshots/06_country_comparison.PNG)

## 🚀 Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Visual Studio Code or Android Studio
- A REST Countries API key

### Installation

1. Clone the repository:

```bash
git clone https://github.com/ayoub3sassi-hub/travel-explorer.git
```

2. Navigate to the project directory:

```bash
cd travel-explorer
```

3. Install dependencies:

```bash
flutter pub get
```

4. Run the application with your API key:

```bash
flutter run --dart-define=RC_API_KEY=YOUR_API_KEY
```

Replace `YOUR_API_KEY` with your own REST Countries API key.

**Important:** Never commit or publish your API key.

For Chrome, make sure `localhost` is included in the API key's allowed origins.

## 🧪 Testing

Run the application tests with:

```bash
flutter test
```

Analyze the project with:

```bash
flutter analyze
```

## 👨‍💻 Author

**Ayoub Sassi**

GitHub: [@ayoub3sassi-hub](https://github.com/ayoub3sassi-hub)

---

Developed with Flutter ❤️

