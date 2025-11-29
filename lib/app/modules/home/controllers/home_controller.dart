import 'package:get/get.dart';
import '../../../core/base/base_controller.dart';
import '../../../core/utils/logger.dart';
import '../../../data/models/user_model.dart';
import '../../../data/repositories/user_repository.dart';

// Using BaseController because:
// - Fetches data from API (async operation)
// - Has loading state (while fetching users)
// - Has error state (if API fails)
// - Has empty state (if no users found)
// - Needs consistent error handling
class HomeController extends BaseController {
  final UserRepository _userRepository;

  HomeController(this._userRepository);

  // Observable state
  final _users = <UserModel>[].obs;
  final _counter = 0.obs;

  // Getters
  List<UserModel> get users => _users;
  int get counter => _counter.value;

  @override
  void onInit() {
    super.onInit();
    Logger.info('HomeController initialized', tag: 'HOME');
    fetchUsers();
  }

  void incrementCounter() {
    _counter.value++;
    Logger.debug('Counter incremented: ${_counter.value}', tag: 'HOME');
  }

  Future<void> fetchUsers() async {
    final users = await handleAsync(
      () => _userRepository.getUsers(),
      errorMessage: 'Failed to load users',
    );

    if (users != null) {
      _users.value = users;
      if (users.isEmpty) {
        setEmpty();
      }
      Logger.info('Fetched ${users.length} users', tag: 'HOME');
    }
  }

  Future<void> refreshUsers() async {
    await fetchUsers();
  }

  void navigateToUserDetail(UserModel user) {
    Logger.debug('Navigating to user detail: ${user.name}', tag: 'HOME');
    Get.toNamed('/user-detail', arguments: user);
  }

  @override
  void onClose() {
    Logger.info('HomeController disposed', tag: 'HOME');
    super.onClose();
  }
}
