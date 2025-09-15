# Blueprint: Dinner Menu App

## 1. App Overview

The Dinner Menu app is a mobile application designed to help users discover restaurants based on specific food tags. Instead of searching by restaurant name or location, users can select tags related to taste, texture, or ingredients (e.g., 'spicy', 'crispy', 'beef') to find establishments that offer the desired culinary experience.

### Core Features:
- **Tag-Based Search**: The primary feature, allowing users to find restaurants by selecting one or more descriptive tags.
- **Restaurant Profiles**: View detailed information for each restaurant, including main dishes, side menus, and corkage policies.
- **Dynamic Theming**: Supports both light and dark modes for a comfortable user experience.

## 2. Project Structure

The project follows a clean, layered architecture to separate concerns:

- `lib/`
  - `data/`: Handles data sources and repositories.
    - `repositories/`: Contains `RestaurantRepository`, which fetches data from Firestore.
  - `domain/`: Contains the core business logic and data models (entities).
    - `entities/`: Defines the data structures like `Restaurant`, `Menu`, and `Tags`.
  - `presentation/`: Contains all UI-related components.
    - `screens/`: Individual screens of the app (`HomePage`, `SearchScreen`, `SearchResultsScreen`, `RestaurantDetailScreen`).
  - `main.dart`: The main entry point of the application, responsible for initialization and routing.
- `tools/`: Contains utility scripts for development.
  - `seed_firestore.dart`: A script to populate the Firestore database with sample restaurant data.

## 3. Core Features in Detail

### Data Model
- **Restaurant**: The main entity, containing its name, a list of `Menu` items, `Tags`, corkage information, and notes.
- **Menu**: Represents a food item with a name, description, and an optional image URL.
- **Tags**: A collection of strings categorized into `taste`, `texture`, and `carb`.

### Data Management
- **Backend**: `Cloud Firestore` is used as the backend to store and retrieve restaurant data.
- **Repository**: `RestaurantRepository` abstracts the data fetching logic. Its `searchRestaurants` method queries the `restaurants` collection in Firestore, filtering documents where the `tags.taste`, `tags.texture`, or `tags.carb` arrays contain the selected tags.

### Search Logic
1.  **Tag Selection**: On `SearchScreen`, the user selects multiple tags from predefined lists.
2.  **Querying**: When the search is submitted, `SearchResultsScreen` is loaded. It calls `RestaurantRepository` with the set of selected tags.
3.  **Filtering**: The repository uses Firestore's `array-contains-any` query to efficiently find all restaurants that match at least one of the selected tags.
4.  **Display**: The results are displayed in a list, and tapping an item navigates to the `RestaurantDetailScreen`.

### Data Seeding
- To facilitate testing, a `tools/seed_firestore.dart` script is provided. This standalone Dart script initializes a connection to Firebase and uploads a predefined list of sample restaurants to the Firestore database. This ensures that developers have immediate data to test the application's functionality.

## 4. UI/UX Design

### Screen Flow
1.  **`HomePage`**: The landing screen. It features a prominent fake search bar at the top and a welcoming message at the center.
2.  **`SearchScreen`**: Activated by tapping the search bar. Here, users can browse and select from various tags.
3.  **`SearchResultsScreen`**: Displays a list of restaurants that match the selected tags.
4.  **`RestaurantDetailScreen`**: Shows all details for a single selected restaurant, including menus, tags, and notes.

### Design Philosophy
- **Modern & Clean**: The app uses Material 3 components for a modern look and feel.
- **Typography**: `google_fonts` (specifically the Lato font) is used to provide clean and readable text.
- **Theming**: The app includes a `ThemeProvider` to allow users to toggle between a light theme (seeded from `Colors.orange`) and a corresponding dark theme.
- **Home Screen**: The home screen is designed to be inviting and immediately guide the user to the app's core functionality. The top search bar provides a clear call to action.

## 5. Setup & Running

1.  **Firebase Configuration**: Before running the app, configure Firebase by running the following command in the terminal and following the prompts:
    ```shell
    flutterfire configure
    ```

2.  **Seed Database (Optional but Recommended)**: To populate the Firestore database with sample data, run the seeding script:
    ```shell
    dart run tools/seed_firestore.dart
    ```

3.  **Run the App**: Once the setup is complete, run the app as usual:
    ```shell
    flutter run
    ```
