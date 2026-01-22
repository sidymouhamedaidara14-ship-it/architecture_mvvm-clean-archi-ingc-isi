import 'package:flutter/material.dart';

class AppState extends ChangeNotifier {
  static final AppState _singleton = AppState._internal();

  AppState._internal();

  factory AppState() => _singleton;

  ThemeMode? themechoisi;

  bool estConnect = false;

  //Notifications de tous les widgets abonnés à notre instance
  void update(VoidCallback callback) {
    callback();
    notifyListeners(); // ce qui permet de rebuilder toutes les pages abonnées
  }
}
