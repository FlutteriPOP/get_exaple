import '../models/user_model.dart';
import '../providers/api_provider.dart';

class UserRepository {
  final ApiProvider _apiProvider;

  UserRepository(this._apiProvider);

  Future<List<UserModel>> getUsers() async {
    try {
      final response = await _apiProvider.get('/users');
      final List<dynamic> data = response.data;
      return data.map((json) => UserModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to fetch users: $e');
    }
  }

  Future<UserModel> getUserById(int id) async {
    try {
      final response = await _apiProvider.get('/users/$id');
      return UserModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch user: $e');
    }
  }

  Future<UserModel> createUser(UserModel user) async {
    try {
      final response = await _apiProvider.post('/users', data: user.toJson());
      return UserModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to create user: $e');
    }
  }
}
