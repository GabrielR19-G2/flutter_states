part of 'usuario_cubit.dart';

//porque no queremos que cambie
@immutable
// definicion de la clase abstracta
abstract class UsuarioState {}

// estado inicial
// la app va a tener las propiedades del estado inicial
class UsuarioInitial extends UsuarioState {
  final existeUsuario = false; // todavia no tenemos usuario

  @override
  String toString() => 'UsuarioInicial: existeusuario: $existeUsuario';
}

class UsuarioActivo extends UsuarioState {
  final existeUsuario = true;
  final User user;

  UsuarioActivo(this.user);
}
