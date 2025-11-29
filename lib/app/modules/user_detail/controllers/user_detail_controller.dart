import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/user_model.dart';

// Using GetxController because:
// - Data is passed via arguments (no API call)
// - No loading state needed
// - No error handling needed
// - Just displaying static data
class UserDetailController extends GetxController {
  late final UserModel user;

  @override
  void onInit() {
    super.onInit();
    user = Get.arguments as UserModel;
  }

  void showUserInfo() {
    Get.dialog(
      AlertDialog(
        title: const Text('User Information'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('ID: ${user.id}'),
            Text('Name: ${user.name}'),
            Text('Email: ${user.email}'),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Close')),
        ],
      ),
    );
  }

  void goBack() {
    Get.back();
  }
}

// Alternative: If you need to fetch additional user details from API
// Uncomment this and use BaseController instead:
/*
import '../../../core/base/base_controller.dart';
import '../../../data/repositories/user_repository.dart';

class UserDetailController extends BaseController {
  final UserRepository _repository;
  UserDetailController(this._repository);
  
  late UserModel user;
  final _additionalInfo = Rx<Map<String, dynamic>?>(null);
  
  @override
  void onInit() {
    super.onInit();
    user = Get.arguments as UserModel;
    loadAdditionalDetails();
  }
  
  Future<void> loadAdditionalDetails() async {
    final details = await handleAsync(
      () => _repository.getUserById(user.id),
      errorMessage: 'Failed to load user details',
    );
    if (details != null) {
      _additionalInfo.value = details.toJson();
    }
  }
}
*/
