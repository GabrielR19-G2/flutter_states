part of 'user_bloc.dart';

// crear diferentes estados, diferentes clases que van a ayudar a cambiar el estado facilmente -> abstract class
// immutable -> no se puede cambiar
// abstract -> no se puede crear instancias de la clase
@immutable
abstract class UserState {
  final bool existUser;
  final User? user;

  // {} -> argumentos con nombre -> valores por defecto
  const UserState({this.existUser = false, this.user});
}

// estado inicial, para saber que propiedades tiene y que bloc lo reconozca
class UserInitialState extends UserState {
  // al crear una nueva instancia, no hay usuario y no existe el usuario
  const UserInitialState() : super(existUser: false, user: null);
}

/// State con usuario existente
class UserSetState extends UserState {
  final User newUser;

  // nuevo estado con usuario.
  const UserSetState(this.newUser) : super(existUser: true, user: newUser);
}
