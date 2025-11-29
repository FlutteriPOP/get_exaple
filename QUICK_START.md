# Quick Start Guide

## 🚀 Running the App

```bash
# Get dependencies
flutter pub get

# Run the app
flutter run
```

## 📱 What You'll See

### Home Screen
- List of users fetched from API
- Counter demonstration (reactive state)
- Pull-to-refresh functionality
- Tap user to see details
- Settings icon in app bar

### User Detail Screen
- User information display
- Dialog demonstration
- Back navigation

### Settings Screen
- Dark mode toggle
- Notifications toggle
- About dialog

## 🎯 Key Features Demonstrated

### 1. BaseController
All controllers extend `BaseController` for automatic state management:

```dart
class HomeController extends BaseController {
  Future<void> fetchData() async {
    final data = await handleAsync(
      () => repository.getData(),
      errorMessage: 'Failed to load',
    );
  }
}
```

**Benefits:**
- Automatic loading states
- Consistent error handling
- Built-in empty state
- Lifecycle logging

### 2. Dependency Injection with Bindings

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

### 3. Reactive State Management

```dart
// In Controller
final _counter = 0.obs;
int get counter => _counter.value;

// In View
Obx(() => Text('${controller.counter}'))
```

### 4. Type-Safe Views

```dart
class HomeView extends GetView<HomeController> {
  // controller is automatically available
}
```

### 5. Named Routes

```dart
Get.toNamed('/user-detail', arguments: user);
```

### 6. Reusable Widgets

- `CustomButton` - Styled button with loading state
- `CustomTextField` - Styled text field with validation
- `LoadingOverlay` - Full-screen loading indicator
- `EmptyState` - Empty state placeholder

### 7. Utilities

- **Logger**: `Logger.info('message', tag: 'TAG')`
- **Validators**: `Validators.email(value)`
- **Extensions**: `context.screenWidth`, `'text'.capitalize()`
- **DialogHelper**: `DialogHelper.showConfirmation()`

### 8. Constants & Colors

```dart
AppConstants.baseUrl
AppColors.primary
```

## 🏗️ Adding a New Feature

### Step 1: Create Module Structure
```
lib/app/modules/my_feature/
├── bindings/
│   └── my_feature_binding.dart
├── controllers/
│   └── my_feature_controller.dart
└── views/
    └── my_feature_view.dart
```

### Step 2: Create Binding
```dart
class MyFeatureBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MyFeatureController>(() => MyFeatureController());
  }
}
```

### Step 3: Create Controller
```dart
class MyFeatureController extends BaseController {
  @override
  void onInit() {
    super.onInit();
    Logger.info('MyFeatureController initialized', tag: 'MY_FEATURE');
  }
  
  Future<void> loadData() async {
    await handleAsync(
      () => repository.getData(),
      errorMessage: 'Failed to load data',
    );
  }
}
```

### Step 4: Create View
```dart
class MyFeatureView extends GetView<MyFeatureController> {
  const MyFeatureView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Feature')),
      body: Obx(() {
        if (controller.isBusy) {
          return const Center(child: CircularProgressIndicator());
        }
        return const Center(child: Text('Content'));
      }),
    );
  }
}
```

### Step 5: Add Route
```dart
// app_routes.dart
static const myFeature = '/my-feature';

// app_pages.dart
GetPage(
  name: AppRoutes.myFeature,
  page: () => const MyFeatureView(),
  binding: MyFeatureBinding(),
),
```

### Step 6: Navigate
```dart
Get.toNamed(AppRoutes.myFeature);
```

## 🧪 Testing

### Unit Test Example
```dart
void main() {
  late MyController controller;
  
  setUp(() {
    Get.put<MockRepository>(MockRepository());
    controller = MyController(Get.find());
  });
  
  tearDown(() {
    Get.reset();
  });
  
  test('fetchData updates state', () async {
    await controller.fetchData();
    expect(controller.isBusy, false);
  });
}
```

## 📚 Common Patterns

### Loading State
```dart
Obx(() {
  if (controller.isBusy) {
    return CircularProgressIndicator();
  }
  return YourContent();
})
```

### Error Handling
```dart
await handleAsync(
  () => apiCall(),
  errorMessage: 'Custom error message',
  showError: true,
);
```

### Form Validation
```dart
CustomTextField(
  label: 'Email',
  validator: Validators.email,
  controller: emailController,
)
```

### Snackbar
```dart
Get.snackbar(
  'Title',
  'Message',
  snackPosition: SnackPosition.BOTTOM,
);
```

### Dialog
```dart
final confirmed = await DialogHelper.showConfirmation(
  title: 'Delete',
  message: 'Are you sure?',
);
```

## 🎨 Customization

### Change Theme
Edit `lib/app/core/theme/app_theme.dart`

### Change Colors
Edit `lib/app/core/values/app_colors.dart`

### Change API Base URL
Edit `lib/app/core/values/app_constants.dart`

### Add Translations
```dart
class Messages extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'en_US': {'hello': 'Hello'},
    'es_ES': {'hello': 'Hola'},
  };
}
```

## 🔧 Troubleshooting

### Issue: Controller not found
**Solution**: Make sure binding is added to route in `app_pages.dart`

### Issue: State not updating
**Solution**: Use `.obs` for reactive variables and `Obx()` in view

### Issue: Dependency not found
**Solution**: Add dependency in binding with `Get.lazyPut()` or `Get.put()`

## 📖 Next Steps

1. Read `ARCHITECTURE.md` for detailed architecture info
2. Read `GETX_PATTERNS.md` for common patterns
3. Explore the code in `lib/app/modules/`
4. Try adding your own feature
5. Check out [GetX documentation](https://pub.dev/packages/get)

## 💡 Tips

- Use `Logger` for debugging
- Extend `BaseController` for consistent behavior
- Use `GetView<T>` for type safety
- Keep controllers focused on business logic
- Use repositories for data access
- Create reusable widgets in `core/widgets`
- Define constants in `app_constants.dart`
- Use extensions for common operations

Happy coding! 🎉
