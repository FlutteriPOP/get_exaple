# When to Use BaseController and BaseView

## 🎯 Quick Decision Guide

### Use BaseController When:
✅ You need to fetch data from API/database  
✅ You have loading states  
✅ You need error handling  
✅ You might have empty states (no data)  
✅ You want consistent state management  

### Use GetxController When:
✅ Simple state management (toggles, counters)  
✅ No API calls or async operations  
✅ No loading/error states needed  
✅ Local state only (like form inputs)  

---

### Use BaseView When:
✅ Your controller extends BaseController  
✅ You want automatic loading/error/empty UI  
✅ You need consistent UX patterns  
✅ You want less boilerplate code  

### Use GetView When:
✅ Simple UI without complex states  
✅ You need full control over the UI  
✅ No loading/error/empty states  
✅ Static or simple reactive content  

---

## 📊 Examples by Use Case

### ✅ Use BaseController + BaseView

#### 1. **Data Fetching Screens**
```dart
// ✅ GOOD - Fetching users from API
class UserListController extends BaseController {
  final UserRepository _repository;
  final _users = <User>[].obs;
  
  List<User> get users => _users;
  
  Future<void> fetchUsers() async {
    final users = await handleAsync(
      () => _repository.getUsers(),
      errorMessage: 'Failed to load users',
    );
    if (users != null) {
      _users.value = users;
      if (users.isEmpty) setEmpty();
    }
  }
}

class UserListView extends BaseView<UserListController> {
  @override
  Widget buildContent(BuildContext context) {
    return ListView.builder(...);
  }
  
  @override
  void onRetry() => controller.fetchUsers();
}
```

#### 2. **Search/Filter Screens**
```dart
// ✅ GOOD - Search with API calls
class SearchController extends BaseController {
  Future<void> search(String query) async {
    final results = await handleAsync(
      () => _repository.search(query),
      errorMessage: 'Search failed',
    );
    // Handle results
  }
}
```

#### 3. **Profile/Detail Screens with API**
```dart
// ✅ GOOD - Loading profile data
class ProfileController extends BaseController {
  Future<void> loadProfile() async {
    final profile = await handleAsync(
      () => _repository.getProfile(),
      errorMessage: 'Failed to load profile',
    );
  }
}
```

#### 4. **Dashboard/Analytics Screens**
```dart
// ✅ GOOD - Loading multiple data sources
class DashboardController extends BaseController {
  Future<void> loadDashboard() async {
    final data = await handleAsync(
      () => Future.wait([
        _repository.getStats(),
        _repository.getCharts(),
      ]),
      errorMessage: 'Failed to load dashboard',
    );
  }
}
```

---

### ✅ Use GetxController + GetView

#### 1. **Settings Screens**
```dart
// ✅ GOOD - Simple toggles, no API calls
class SettingsController extends GetxController {
  final _isDarkMode = false.obs;
  
  void toggleDarkMode(bool value) {
    _isDarkMode.value = value;
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }
}

class SettingsView extends GetView<SettingsController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => SwitchListTile(...)),
    );
  }
}
```

#### 2. **Form Screens (Local State)**
```dart
// ✅ GOOD - Form validation, no API yet
class LoginFormController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final _isValid = false.obs;
  
  void validateForm() {
    _isValid.value = emailController.text.isNotEmpty &&
                     passwordController.text.length >= 6;
  }
}
```

#### 3. **Counter/Timer Screens**
```dart
// ✅ GOOD - Simple state changes
class CounterController extends GetxController {
  final _count = 0.obs;
  int get count => _count.value;
  
  void increment() => _count.value++;
  void decrement() => _count.value--;
}
```

#### 4. **Static Content Screens**
```dart
// ✅ GOOD - About, Help, Terms screens
class AboutController extends GetxController {
  final version = '1.0.0';
  
  void showLicenses() {
    Get.dialog(...);
  }
}
```

---

## 🔄 Hybrid Approach

Sometimes you need both! Use BaseController but GetView:

```dart
// Controller needs async operations
class ProductDetailController extends BaseController {
  Future<void> loadProduct(int id) async {
    final product = await handleAsync(
      () => _repository.getProduct(id),
      errorMessage: 'Failed to load product',
    );
  }
}

// But you want custom UI control
class ProductDetailView extends GetView<ProductDetailController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        // Custom loading/error/content UI
        if (controller.isBusy) return CustomLoadingWidget();
        if (controller.hasError) return CustomErrorWidget();
        return CustomContentWidget();
      }),
    );
  }
}
```

---

## 📋 Real-World Examples from This Project

### HomeView - Uses BaseView ✅
**Why?**
- Fetches users from API
- Has loading state
- Has error state
- Has empty state (no users)
- Needs retry functionality

```dart
class HomeController extends BaseController {
  Future<void> fetchUsers() async {
    final users = await handleAsync(...);
  }
}

class HomeView extends BaseView<HomeController> {
  // Automatic loading/error/empty handling
}
```

---

### SettingsView - Uses GetView ✅
**Why?**
- No API calls
- Simple toggles
- No loading states
- No error handling needed
- Just local state changes

```dart
class SettingsController extends GetxController {
  void toggleDarkMode(bool value) {
    // Just update local state
  }
}

class SettingsView extends GetView<SettingsController> {
  // Simple UI with switches
}
```

---

### UserDetailView - Uses GetView ✅
**Why?**
- Receives data via arguments (no API call)
- No loading state needed
- No error handling needed
- Static display of data

```dart
class UserDetailController extends GetxController {
  late final UserModel user;
  
  @override
  void onInit() {
    user = Get.arguments; // Data already available
  }
}

class UserDetailView extends GetView<UserDetailController> {
  // Just display the data
}
```

**Alternative:** If you need to fetch additional user details:
```dart
class UserDetailController extends BaseController {
  Future<void> loadUserDetails(int id) async {
    final details = await handleAsync(...);
  }
}

class UserDetailView extends BaseView<UserDetailController> {
  // Now has automatic loading/error handling
}
```

---

## 🎨 Decision Tree

```
Does your screen need to fetch data from API/database?
│
├─ YES → Does it have loading/error/empty states?
│   │
│   ├─ YES → Use BaseController + BaseView
│   │         (Most data-driven screens)
│   │
│   └─ NO → Use BaseController + GetView
│             (Need async but custom UI)
│
└─ NO → Is it just local state (toggles, forms, counters)?
    │
    ├─ YES → Use GetxController + GetView
    │         (Settings, forms, simple screens)
    │
    └─ NO → Use GetxController + GetView
              (Static content, navigation hubs)
```

---

## 💡 Pro Tips

### 1. **Start Simple, Upgrade When Needed**
```dart
// Start with GetxController
class MyController extends GetxController { }

// Later, when you add API calls, upgrade to BaseController
class MyController extends BaseController { }
```

### 2. **BaseController Benefits**
- Automatic state management (idle/busy/error/empty)
- `handleAsync()` for consistent error handling
- Built-in logging
- Less boilerplate

### 3. **BaseView Benefits**
- Automatic loading/error/empty UI
- Consistent UX across app
- Less code duplication
- Easy retry functionality

### 4. **When NOT to Use BaseView**
- You need highly custom loading/error UI
- Different screens need different error patterns
- You want full control over state transitions

---

## 📊 Summary Table

| Screen Type | Controller | View | Reason |
|------------|-----------|------|--------|
| User List | BaseController | BaseView | API + States |
| Product Detail | BaseController | BaseView | API + States |
| Search | BaseController | BaseView | API + States |
| Dashboard | BaseController | BaseView | API + States |
| Settings | GetxController | GetView | Local State |
| About | GetxController | GetView | Static |
| Counter | GetxController | GetView | Simple State |
| Form (no submit) | GetxController | GetView | Local State |
| Login (with API) | BaseController | GetView | API + Custom UI |

---

## 🚀 Quick Checklist

Before creating a new screen, ask:

- [ ] Will I fetch data from API? → **BaseController**
- [ ] Do I need loading indicators? → **BaseController**
- [ ] Do I need error handling? → **BaseController**
- [ ] Might I have empty states? → **BaseController**
- [ ] Do I want automatic UI states? → **BaseView**
- [ ] Is it just toggles/counters? → **GetxController**
- [ ] Is it static content? → **GetxController**
- [ ] Do I need custom error UI? → **GetView**

---

## 🎯 The Golden Rule

> **Use BaseController when you have async operations that can fail.**  
> **Use BaseView when you want automatic loading/error/empty UI.**  
> **Use GetxController + GetView for everything else.**

Most CRUD apps will use BaseController + BaseView for 70% of screens!
