import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/base/base_view.dart';
import '../controllers/home_controller.dart';

// Using BaseView because:
// - Controller extends BaseController (has states)
// - Needs automatic loading/error/empty UI
// - Wants consistent UX patterns
// - Benefits from built-in retry functionality
class HomeView extends BaseView<HomeController> {
  const HomeView({super.key});

  @override
  PreferredSizeWidget? buildAppBar(BuildContext context) {
    return AppBar(
      title: const Text('GetX Example'),
      centerTitle: true,
      actions: [
        IconButton(
          icon: const Icon(Icons.settings),
          onPressed: () => Get.toNamed('/settings'),
        ),
      ],
    );
  }

  @override
  Widget buildContent(BuildContext context) {
    return RefreshIndicator(
      onRefresh: controller.refreshUsers,
      child: Column(
        children: [
          _buildCounterSection(),
          Expanded(child: _buildUserList()),
        ],
      ),
    );
  }

  @override
  Widget buildEmpty() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inbox, size: 48, color: Colors.grey),
          SizedBox(height: 16),
          Text('No users found'),
        ],
      ),
    );
  }

  @override
  void onRetry() {
    controller.fetchUsers();
  }

  Widget _buildCounterSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.blue.shade50,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Obx(
            () => Text(
              'Counter: ${controller.counter}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          ElevatedButton(
            onPressed: controller.incrementCounter,
            child: const Text('Increment'),
          ),
        ],
      ),
    );
  }

  Widget _buildUserList() {
    return ListView.builder(
      itemCount: controller.users.length,
      itemBuilder: (context, index) {
        final user = controller.users[index];
        return ListTile(
          leading: CircleAvatar(child: Text(user.name[0])),
          title: Text(user.name),
          subtitle: Text(user.email),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () => controller.navigateToUserDetail(user),
        );
      },
    );
  }
}
