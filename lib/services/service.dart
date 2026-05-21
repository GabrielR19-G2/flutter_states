import 'package:flutter/material.dart';
import 'package:estados/models/user.dart';

// changeNotifier -> notifica cambios
class UsuarioService with ChangeNotifier {
  User? _user;

  User? get user => _user;

  bool get existeUsuario => _user != null ? true : false;

  /// Para cargar usuario. Para establecer valor de usuario.
  set usuario(User user) {
    _user = user;
    // manda msg a todos los lugares donde se este usando el usuario Service o la instancia de provider
    notifyListeners();
  }

  void cambiarEdad(int edad) {
    if (existeUsuario) _user?.age = edad;
    notifyListeners();
  }

  void removerUsuario() {
    if (existeUsuario) {
      _user = null;
    }
    notifyListeners();
  }

  void agregarProfesion([String? proffesion]) {
    if (existeUsuario) {
      _user?.proffesions.add('profession ${user!.proffesions.length + 1}');
      notifyListeners();
    }
  }
}
