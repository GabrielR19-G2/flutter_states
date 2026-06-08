part of 'user_bloc.dart';
// que eventos queremos llamar
// activarUsuario(User usuario)

// userEvent -> objetivo -> crear eventos que van a extender de UserEvent. Nuestro bloc va a saber que eventos va a esperar
@immutable
abstract class UserEvent {}

class ActivateUser extends UserEvent {
  final User user;

  // constructor posicional, siempre tienen que mandar el usuario
  ActivateUser(this.user);
}

/// método utilizado para actualizar la edad del usuario
class ChangeUserAge extends UserEvent {
  final int age;
  ChangeUserAge(this.age);
}

class AddProfession extends UserEvent {
  final String profession;
  AddProfession(this.profession);
}

class DeleteUser extends UserEvent {}
