# Property Finder App

A Flutter application built with Clean Architecture, SOLID principles, and BLoC pattern for managing and browsing property listings.

## Features

- **Property List**: Browse properties with pagination (10 items per page)
- **Search Functionality**: Filter properties by name or city
- **Property Details**: View detailed information about each property
- **Favorites**: Add/remove properties from favorites (persisted with SharedPreferences)
- **Responsive Design**: Elegant and modern UI that adapts to different screen sizes
- **Pull-to-Refresh**: Refresh the property list by pulling down

## Architecture

This app follows **Clean Architecture** principles with clear separation of concerns:

### Domain Layer
- **Entities**: Core business objects (`Property`)
- **Repositories**: Abstract contracts for data access
- **Use Cases**: Business logic implementation

### Data Layer
- **Models**: Data transfer objects with JSON serialization
- **Data Sources**: Local data access (JSON file, SharedPreferences)
- **Repository Implementations**: Concrete implementations of domain repositories

### Presentation Layer
- **BLoC**: State management using flutter_bloc
- **Pages**: Screen implementations
- **Widgets**: Reusable UI components

## SOLID Principles Implementation

- **Single Responsibility**: Each class has one reason to change
- **Open/Closed**: Open for extension, closed for modification
- **Liskov Substitution**: Derived classes are substitutable for base classes
- **Interface Segregation**: Clients depend only on interfaces they use
- **Dependency Inversion**: Depend on abstractions, not concretions

## Dependencies

- `flutter_bloc`: State management
- `equatable`: Value equality
- `shared_preferences`: Local storage for favorites
- `get_it`: Dependency injection
- `injectable`: Code generation for DI
- `json_annotation`: JSON serialization
- `cached_network_image`: Image caching
- `shimmer`: Loading animations

## Getting Started

1. **Install dependencies**:
   ```bash
   flutter pub get
   ```

2. **Generate code**:
   ```bash
   flutter packages pub run build_runner build
   ```

3. **Run the app**:
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── core/
│   └── di/
│       └── injection.dart          # Dependency injection setup
├── data/
│   ├── datasources/
│   │   ├── local_property_datasource.dart
│   │   └── favorites_datasource.dart
│   ├── models/
│   │   └── property_model.dart
│   └── repositories/
│       └── property_repository_impl.dart
├── domain/
│   ├── entities/
│   │   └── property.dart
│   ├── repositories/
│   │   └── property_repository.dart
│   └── usecases/
│       ├── get_properties_usecase.dart
│       ├── get_property_by_id_usecase.dart
│       ├── toggle_favorite_usecase.dart
│       └── get_favorite_properties_usecase.dart
├── presentation/
│   ├── bloc/
│   │   ├── property_list/
│   │   │   ├── property_list_bloc.dart
│   │   │   ├── property_list_event.dart
│   │   │   └── property_list_state.dart
│   │   └── property_detail/
│   │       ├── property_detail_bloc.dart
│   │       ├── property_detail_event.dart
│   │       └── property_detail_state.dart
│   ├── pages/
│   │   ├── home_page.dart
│   │   └── property_detail_page.dart
│   └── widgets/
│       ├── property_card.dart
│       ├── search_bar_widget.dart
│       └── loading_widget.dart
└── main.dart
```

## Key Features Implementation

### Pagination
- Loads 10 properties per page
- Automatic loading when scrolling near the bottom
- Maintains search state during pagination

### Search
- Real-time search as you type
- Searches both property name and city
- Clear search functionality

### Favorites
- Toggle favorite status on property detail page
- Persisted using SharedPreferences
- Visual feedback with heart icon

### Responsive Design
- Material Design 3 components
- Adaptive layouts for different screen sizes
- Smooth animations and transitions

## Data Source

The app uses a local JSON file (`assets/json/data.json`) containing 50 property listings with the following structure:

```json
{
  "id": 1,
  "title": "Modern Apartment",
  "city": "Miami",
  "price": 1200,
  "image": "https://picsum.photos/200/300",
  "description": "Spacious 2-bedroom apartment with ocean view."
}
```

## Testing

The app is structured to be easily testable with:
- Dependency injection for mocking
- Separated business logic in use cases
- Clear interfaces for all dependencies

## Future Enhancements

- Add unit and integration tests
- Implement offline caching
- Add property filtering by price range
- Implement property categories
- Add user authentication
- Add property comparison feature
