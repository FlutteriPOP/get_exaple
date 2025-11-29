# GetX Example - Flutter Clean Architecture

A comprehensive Flutter application demonstrating GetX state management with clean architecture principles and best practices.

## 🏗️ Architecture

This project follows a **clean architecture** pattern with clear separation of concerns:

```
lib/
├── app/
│   ├── core/
│   │   ├── theme/          # App theming
│   │   └── utils/          # Utilities & services
│   ├── data/
│   │   ├── models/         # Data models
│   │   ├── providers/      # API providers
│   │   └── repositories/   # Data repositories
│   ├── modules/
│   │   ├── home/
│   │   │   ├── bindings/   # Dependency injection
│   │   │   ├── controllers/# Business logic
│   │   │   └── views/      # UI components
│   │   ├── settings/
│   │   └── user_detail/
│   └── routes/
│       ├── app_pages.dart  # Route definitions
│       └── app_routes.dart # Route constants
└── main.dart
```

## ✨ Features

### State Management
- **Reactive State**: Using `.obs` for reactive variables
- **GetView**: Type-safe view binding with controllers
- **Obx**: Efficient reactive UI updates
- **Dependency Injection**: Lazy loading with bindings

### Navigation
- **Named Routes**: Clean navigation with route constants
- **Arguments Passing**: Type-safe data passing between screens
- **Transitions**: Smooth page transitions

### API Integration
- **Dio**: HTTP client with error handling
- **Repository Pattern**: Clean data layer abstraction
- **Error Handling**: Comprehensive error management

### Additional Features
- **Connectivity Check**: Real-time network monitoring
- **Theme Management**: Light/Dark mode support
- **Snackbars & Dialogs**: GetX utilities for UI feedback
- **Pull to Refresh**: User list refresh functionality

## 🎯 GetX Best Practices Implemented

### 1. Dependency Injection with Bindings
```dart
class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ApiProvider>(() => ApiProvider());
    Get.lazyPut<UserRepository>(() => UserRepository(Get.find()));
    Get.lazyPut<HomeController>(() => HomeController(Get.find()));
  }
}
```

### 2. Reactive State Management
```dart
final _users = <UserModel>[].obs;
final _isLoading = false.obs;

// Getters for clean access
List<UserModel> get users => _users;
bool get isLoading => _isLoading.value;
```

### 3. GetView for Type Safety
```dart
class HomeView extends GetView<HomeController> {
  // Automatic controller injection
  // Access via: controller.method()
}
```

### 4. Obx for Reactive UI
```dart
Obx(() {
  if (controller.isLoading) {
    return CircularProgressIndicator();
  }
  return ListView(...);
})
```

### 5. Named Routes
```dart
Get.toNamed('/user-detail', arguments: user);
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.10.1 or higher)
- Dart SDK

### Installation

1. Clone the repository
2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## 📱 Screens

### Home Screen
- Displays list of users from API
- Counter demonstration
- Pull to refresh
- Navigation to user details
- Settings access

### User Detail Screen
- Shows detailed user information
- Dialog demonstration
- Back navigation

### Settings Screen
- Dark mode toggle
- Notifications toggle
- About dialog

## 🔧 Key Components

### Controllers
Controllers handle business logic and state management:
- `HomeController`: Manages user list, loading states, and counter
- `UserDetailController`: Handles user detail display
- `SettingsController`: Manages app settings

### Repositories
Repositories abstract data sources:
- `UserRepository`: Handles user-related API calls

### Providers
Providers manage API communication:
- `ApiProvider`: Dio-based HTTP client with error handling

### Services
Services provide app-wide functionality:
- `ConnectivityService`: Monitors network connectivity

## 🎨 Theming

The app supports light and dark themes with Material 3 design:
- Defined in `app/core/theme/app_theme.dart`
- Toggle via Settings screen
- Persistent theme state with GetX

## 🧪 Testing

The architecture supports easy testing:
- Controllers are testable in isolation
- Repositories can be mocked
- Dependency injection facilitates unit testing

## 📚 Learn More

### GetX Features Used
- State Management (Reactive & Simple)
- Route Management
- Dependency Management
- Utils (Snackbar, Dialog, BottomSheet)
- Theme Management

### Resources
- [GetX Documentation](https://pub.dev/packages/get)
- [Flutter Documentation](https://flutter.dev/docs)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)

## 🤝 Contributing

This is an example project demonstrating best practices. Feel free to use it as a template for your projects.

## 📄 License

This project is open source and available for educational purposes.
