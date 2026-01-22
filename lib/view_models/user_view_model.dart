// sans utilisation de provider

import 'package:app_mvvm_isi/models/user_model.dart';
import 'package:app_mvvm_isi/repositories/user_repository.dart';

class UserViewModel {
  final UserRepository repository; // Polymorphisme

  UserViewModel(this.repository);

  // Déclaration des variables d'état qui gère l'affichage
  List<UserModel> utilisateur = [];

  String? erreur;

  bool isLoading = false;

  Future<void> chargementUtilisateurs() async {
    erreur = null;
    isLoading = true;
    try {
      utilisateur = await repository.fetchAllUsers();
    } catch (e) {
      erreur = e.toString();
      isLoading = false;
    } finally {
      isLoading = false;
    }
  }
}
