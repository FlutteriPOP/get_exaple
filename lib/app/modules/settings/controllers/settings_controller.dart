import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/logger.dart';

// Using GetxController because:
// - No API calls or async operations
// - Simple toggle states (dark mode, notifications)
// - No loading/error states needed
// - Just local state management
class SettingsController extends GetxController {
  final _isDarkMode = false.obs;
  final _notificationsEnabled = true.obs;

  bool get isDarkMode => _isDarkMode.value;
  bool get notificationsEnabled => _notificationsEnabled.value;

  @override
  void onInit() {
    super.onInit();
    Logger.info('SettingsController initialized', tag: 'SETTINGS');
  }

  void toggleDarkMode(bool value) {
    _isDarkMode.value = value;
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
    Logger.info('Dark mode: $value', tag: 'SETTINGS');
  }

  void toggleNotifications(bool value) {
    _notificationsEnabled.value = value;
    Get.snackbar(
      'Notifications',
      value ? 'Notifications enabled' : 'Notifications disabled',
      snackPosition: SnackPosition.BOTTOM,
    );
    Logger.info('Notifications: $value', tag: 'SETTINGS');
  }
}
