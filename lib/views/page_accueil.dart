import 'package:app_mvvm_isi/app_state.dart';
import 'package:app_mvvm_isi/repositories/api_user_repository.dart';
import 'package:app_mvvm_isi/view_models/user_view_model.dart';
import 'package:flutter/material.dart';

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  late UserViewModel _umv;

  @override
  void initState() {
    super.initState();

    _umv = UserViewModel(ApiUserRepository());
    _recupereUsers();
  }

  Future<void> _recupereUsers() async {
    setState(() {});
    await _umv.chargementUtilisateurs();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Accueil"),
        actions: [
          IconButton(
            onPressed: () {
              print("Passer en mode Clair");
              AppState().themechoisi =
                  ThemeMode.light; //Modification de la variable
              AppState().update(
                () {},
              ); //Nous permet de Rebuilder toutes les pages abonnées
            },
            icon: Icon(Icons.light_mode),
          ),
          IconButton(
            onPressed: () {
              print("Passer en mode Sombre");
              AppState().themechoisi = ThemeMode.dark;
              AppState().update(() {});
            },
            icon: Icon(Icons.dark_mode),
          ),
        ],
      ),
      body: Center(child: _buildBody(context)),
    );
  }

  Widget _buildBody(BuildContext context) {
    //1. Chargement en cours, on affiche le chargeur
    if (_umv.isLoading) {
      return CircularProgressIndicator();
    }

    //2. Si erreur
    if (_umv.erreur != null) {
      return Text(
        "Une erreur est survenue : ${_umv.erreur!}",
        style: TextStyle(color: Theme.of(context).colorScheme.error),
      );
    }

    //3. Si Liste vide
    if (_umv.utilisateur.isEmpty) {
      return Text("Aucun Utilisateur trouvé");
    }

    //4. Pas besoin d'un if, car à ce niveau, obligatoirement, la
    //variable utilisateur contient des utilisateurs.
    //Donc, on retourne la listView
    return ListView.separated(
      itemBuilder: (context, index) {
        // Récupération de l'utilisateur encours
        final user = _umv.utilisateur[index];
        return ListTile(
          title: Text(user.prenomNom),
          subtitle: Text(user.emailUtilisateur),
          leading: CircleAvatar(
            radius: 40,
            backgroundImage: NetworkImage(
              "https://i.pravatar.cc/160?img=${user.identifiant}",
            ),
          ),
        );
      },
      separatorBuilder: (context, index) => Divider(height: 3),
      itemCount: _umv.utilisateur.length,
    );
  }
}
