import 'package:app_mvvm_isi/models/user_model.dart';

abstract class UserRepository {
  Future<List<UserModel>> fetchAllUsers();
  Future<UserModel> fetchUser(int identifiant);
  Future<UserModel> updateUser(UserModel user);
  Future<UserModel> deleteUser(int identifiant);
}
