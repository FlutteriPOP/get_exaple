import 'package:get/get.dart';

enum ViewState { idle, busy, error, empty }

abstract class BaseController extends GetxController {
  final _viewState = ViewState.idle.obs;
  final _errorMessage = ''.obs;

  ViewState get viewState => _viewState.value;
  String get errorMessage => _errorMessage.value;
  bool get isBusy => _viewState.value == ViewState.busy;
  bool get isIdle => _viewState.value == ViewState.idle;
  bool get hasError => _viewState.value == ViewState.error;
  bool get isEmpty => _viewState.value == ViewState.empty;

  void setIdle() => _viewState.value = ViewState.idle;
  void setBusy() => _viewState.value = ViewState.busy;
  void setError(String message) {
    _viewState.value = ViewState.error;
    _errorMessage.value = message;
  }

  void setEmpty() => _viewState.value = ViewState.empty;

  /// Handle async operations with automatic state management
  Future<T?> handleAsync<T>(
    Future<T> Function() operation, {
    String? errorMessage,
    bool showLoading = true,
    bool showError = true,
  }) async {
    try {
      if (showLoading) setBusy();
      final result = await operation();
      setIdle();
      return result;
    } catch (e) {
      final message = errorMessage ?? e.toString();
      setError(message);
      if (showError) {
        Get.snackbar('Error', message, snackPosition: SnackPosition.BOTTOM);
      }
      return null;
    }
  }

  @override
  void onClose() {
    // Clean up resources
    super.onClose();
  }
}
