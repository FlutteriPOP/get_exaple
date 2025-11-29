# Architecture Documentation

## 📐 Project Structure

```
lib/
├── app/
│   ├── core/                    # Core functionality
│   │   ├── base/               # Base classes
│   │   │   ├── base_controller.dart
│   │   │   └── base_view.dart
│   │   ├── middleware/         # Route middleware
│   │   │   └── auth_middleware.dart
│   │   ├── theme/              # App theming
│   │   │   └── app_theme.dart
│   │   ├── utils/              # Utilities
│   │   │   ├── connectivity_service.dart
│   │   │   ├── dialog_helper.dart
│   │   │   ├── extensions.dart
│   │   │   ├── logger.dart
│   │   │   └── validators.dart
│   │   ├── values/             # Constants & colors
│   │   │   ├── app_colors.dart
│   │   │   └── app_constants.dart
│   │   └── widgets/            # Reusable widgets
│   │       ├── custom_button.dart
│   │       ├── custom_text_field.dart
│   │       ├── empty_state.dart
│   │       └── loading_overlay.dart
│   ├── data/                   # Data layer
│   │   ├── models/            # Data models
│   │   │   └── user_model.dart
│   │   ├── providers/         # API providers
│   │   │   └── api_provider.dart
│   │   └── repositories/      # Data repositories
│   │       └── user_repository.dart
│   ├── modules/               # Feature modules
│   │   ├── home/
│   │   │   ├── bindings/     # Dependency injection
│   │   │   ├── controllers/  # Business logic
│   │   │   └── views/        # UI components
│   │   ├── settings/
│   │   └── user_detail/
│   └── routes/                # Navigation
│       ├── app_pages.dart
│       └── app_routes.dart
└── main.dart
```

## 🏛️ Architecture Layers

### 1. Core Layer
Contains shared functionality used across the app:

- **Base Classes**: `BaseController`, `BaseView` for common functionality
- **Utilities**: Logger, validators, extensions, helpers
- **Widgets**: Reusable UI components
- **Theme**: App-wide styling
- **Constants**: App configuration values

### 2. Data Layer
Handles data operations:

- **Models**: Data structures (DTOs)
- **Providers**: API communication (Dio)
- **Repositories**: Data access abstraction

### 3. Modules Layer
Feature-based organization:

Each module contains:
- **Bindings**: Dependency injection setup
- **Controllers**: Business logic & state management
- **Views**: UI components

### 4. Routes Layer
Navigation management:
- **app_routes.dart**: Route constants
- **app_pages.dart**: Route definitions with bindings

## 🎯 Key Components

### BaseController
All controllers extend `BaseController` for:
- Automatic state management (idle, busy, error, empty)
- Error handling with `handleAsync()`
- Lifecycle management
- Consistent error messaging

```dart
class HomeController extends BaseController {
  Future<void> fetchData() async {
    final data = await handleAsync(
      () => repository.getData(),
      errorMessage: 'Failed to load data',
    );
  }
}
```

### BaseView
Optional base view for consistent UI patterns:
- Automatic loading/error/empty states
- Standardized error handling
- Reusable UI structure

### Logger
Centralized logging with tags:
```dart
Logger.info('User logged in', tag: 'AUTH');
Logger.error('API failed', tag: 'API', error: e);
```

### Validators
Form validation utilities:
```dart
CustomTextField(
  validator: Validators.email,
)
```

### Extensions
Helpful extensions for common operations:
```dart
context.screenWidth
context.hideKeyboard()
'hello'.capitalize()
DateTime.now().isToday
```

## 🔄 Data Flow

```
View → Controller → Repository → Provider → API
                ↓
            State Update
                ↓
            View Rebuild
```

1. **View** triggers action
2. **Controller** handles business logic
3. **Repository** fetches/processes data
4. **Provider** makes API calls
5. **Controller** updates state
6. **View** rebuilds reactively

## 🧩 Dependency Injection

Using GetX Bindings for clean DI:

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

Benefits:
- Lazy initialization
- Automatic disposal
- Testable (easy to mock)
- Clear dependency graph

## 🎨 State Management

### Reactive State (.obs)
```dart
final _counter = 0.obs;
int get counter => _counter.value;

// In view
Obx(() => Text('${controller.counter}'))
```

### View States
Using `BaseController`:
- **idle**: Normal state
- **busy**: Loading
- **error**: Error occurred
- **empty**: No data

## 🧪 Testing Strategy

### Unit Tests
Test controllers in isolation:
```dart
test('fetchUsers updates state', () async {
  final mockRepo = MockUserRepository();
  final controller = HomeController(mockRepo);
  
  await controller.fetchUsers();
  
  expect(controller.users.length, greaterThan(0));
});
```

### Widget Tests
Test views with mock controllers:
```dart
testWidgets('HomeView displays users', (tester) async {
  Get.put(MockHomeController());
  await tester.pumpWidget(HomeView());
  expect(find.byType(ListView), findsOneWidget);
});
```

## 🔐 Best Practices

1. **Single Responsibility**: Each class has one clear purpose
2. **Dependency Injection**: Use Bindings, not manual Get.put()
3. **Type Safety**: Use GetView<T> for automatic controller typing
4. **Error Handling**: Use BaseController.handleAsync()
5. **Logging**: Use Logger for debugging
6. **Constants**: Define magic values in app_constants.dart
7. **Validation**: Use Validators for form validation
8. **Extensions**: Use extensions for common operations
9. **Widgets**: Create reusable widgets in core/widgets
10. **State Management**: Use .obs for reactive state

## 🚀 Adding New Features

1. Create module folder: `lib/app/modules/feature_name/`
2. Add binding: `feature_binding.dart`
3. Add controller: `feature_controller.dart` (extends BaseController)
4. Add view: `feature_view.dart` (extends GetView)
5. Register route in `app_routes.dart` and `app_pages.dart`
6. Add models/repositories if needed

## 📚 Resources

- [GetX Documentation](https://pub.dev/packages/get)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [Flutter Best Practices](https://flutter.dev/docs/development/best-practices)
