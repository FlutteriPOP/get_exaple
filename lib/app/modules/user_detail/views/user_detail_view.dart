import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/user_detail_controller.dart';

// Using GetView because:
// - Data is passed via arguments (no API call)
// - No loading state needed
// - Static display of user information
// - Simple UI layout
class UserDetailView extends GetView<UserDetailController> {
  const UserDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User Detail'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 50,
                child: Text(
                  controller.user.name[0],
                  style: const TextStyle(fontSize: 40),
                ),
              ),
            ),
            const SizedBox(height: 24),
            _buildInfoCard('Name', controller.user.name),
            const SizedBox(height: 12),
            _buildInfoCard('Email', controller.user.email),
            const SizedBox(height: 12),
            _buildInfoCard('ID', controller.user.id.toString()),
            const SizedBox(height: 24),
            Center(
              child: ElevatedButton.icon(
                onPressed: controller.showUserInfo,
                icon: const Icon(Icons.info),
                label: const Text('Show Info Dialog'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String label, String value) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Text(
              '$label: ',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Expanded(child: Text(value, style: const TextStyle(fontSize: 16))),
          ],
        ),
      ),
    );
  }
}
