import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/settings_controller.dart';

// Using GetView because:
// - Simple UI with switches and toggles
// - No loading/error/empty states needed
// - Full control over UI layout
// - No complex state management
class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings'), centerTitle: true),
      body: ListView(
        children: [
          Obx(
            () => SwitchListTile(
              title: const Text('Dark Mode'),
              subtitle: const Text('Enable dark theme'),
              value: controller.isDarkMode,
              onChanged: controller.toggleDarkMode,
              secondary: const Icon(Icons.dark_mode),
            ),
          ),
          Obx(
            () => SwitchListTile(
              title: const Text('Notifications'),
              subtitle: const Text('Enable push notifications'),
              value: controller.notificationsEnabled,
              onChanged: controller.toggleNotifications,
              secondary: const Icon(Icons.notifications),
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('About'),
            subtitle: const Text('Version 1.0.0'),
            onTap: () {
              Get.dialog(
                AlertDialog(
                  title: const Text('About'),
                  content: const Text('GetX Example App\nVersion 1.0.0'),
                  actions: [
                    TextButton(
                      onPressed: () => Get.back(),
                      child: const Text('Close'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
