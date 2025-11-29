import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  int? get priority => 1;

  @override
  RouteSettings? redirect(String? route) {
    // Example: Check if user is authenticated
    // final authService = Get.find<AuthService>();
    // if (!authService.isAuthenticated) {
    //   return const RouteSettings(name: '/login');
    // }
    return null;
  }
}
