import 'dart:async';

import 'package:estados/models/user.dart';

class _UsuarioService {
  // privado para controlar la manera en que se modifica la variable
  User _user;

  // single listener
  // StreamController<User> _usuarioStreamController = StreamController<User>();
  // emite valores a todos los q la estan escuchando
  final StreamController<User> _usuarioStreamController =
      StreamController<User>.broadcast();

  // para controlar la manera en que se lee y modifica la informacion
  User get user => _user;

  // ignore: unnecessary_null_comparison
  bool get existeUser => (_user != null) ? true : false;

  // suscribirse al stream
  Stream<User> get usuarioStream => _usuarioStreamController.stream;

  void loadUser(User user) {
    _user = user;
    _usuarioStreamController.add(user);
  }

  void cambiarEdad(int edad) {
    _user.age = edad;
    _usuarioStreamController.add(_user);
  }

  _UsuarioService(this._user);
  // limpiar streams
  dispose() {
    _usuarioStreamController.close();
  }
}

// exportanto instancia de la aplicacion.
// en donde usemos usuarioService, va a usar la misma instancia de _UsuarioService
final usuarioService = _UsuarioService(User());

// stream -> Flujo de informacion
// algo que ingresa y va saliendo informacion
// Como una mangera que se conecta a una llave y todo lo que sale serian los streams
// Stream -> para notificar/decirle a los widgets que hubo cambios y se tienen que redibujar
