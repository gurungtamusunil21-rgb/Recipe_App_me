# Recipe App

Recipe App is a Flutter application for browsing food categories and recipes.
It includes Nepali regional recipes and live recipe data from TheMealDB.

## Features

- Browse recipe categories
- Explore live recipes from TheMealDB
- View ingredients and cooking instructions
- Search for meals by name
- Save favorite meals on the device
- Browse Nepali and regional recipe collections
- View developer information in the app

## Built With

- Flutter
- Dart
- TheMealDB API
- `shared_preferences`
- `http`

## Project Structure

```text
lib/
├── data/          # Nepali recipe data
├── models/        # Category and meal models
├── screens/       # Home, search, favorites, meal list and detail screens
├── services/      # API and local favorites services
├── widgets/       # Reusable user interface widgets
└── main.dart      # Application entry point
```

## Getting Started

### Requirements

- Flutter SDK
- Dart SDK
- Android Studio or another compatible IDE
- An internet connection for live TheMealDB data

### Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/gurungtamusunil21-rgb/Recipe_App_me.git
   cd Recipe_App_me
   ```

2. Install dependencies:

   ```bash
   flutter pub get
   ```

3. Run the app:

   ```bash
   flutter run
   ```

## Testing

Run the existing Flutter tests:

```bash
flutter test
```

## API

Live meal categories, meals and recipe details are fetched from
[TheMealDB API](https://www.themealdb.com/api.php).

## Author

Sunil Gurung

## License

No license has been added yet.
