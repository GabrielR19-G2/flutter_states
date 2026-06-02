import 'package:meta/meta.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/cupertino.dart';

import 'package:estados/models/user.dart';
part 'usuario_state.dart';

class UsuarioCubit extends Cubit<UsuarioState> {
  // Estado inicial que tendra el cubit por defecto
  UsuarioCubit() : super(UsuarioInitial());

  // Como manejaremos estados complejos, usaremos el state.

  void selectUser(User user) {
    //
    emit(UsuarioActivo(user));
  }

  void cambiarEdad(int edad) {
    // referencia
    final currentState = state;
    // Hay usuario
    if (currentState is UsuarioActivo) {
      // hacemos una copia del usuario, regresamos nuevo state y no la mutacion del anterior
      final newUser = currentState.user.copyWith(edad: 24);

      emit(UsuarioActivo(newUser));
    }
  }

  void addProfession({String? proffesion}) {
    final currentState = state;
    if (currentState is UsuarioActivo) {
      final professionsList = currentState.user.proffesions;
      // final newProfessions = [...currentState.user.proffesions] // con el spread se extraen las profesiones y se llena el arreglo con las mismas
      professionsList.add(proffesion ?? 'dev');
      final newUser = currentState.user.copyWith(profesiones: professionsList);
      emit(UsuarioActivo(newUser));
    }
  }

  /// simulacion logout. regresa al usuario al estado inicial
  void borrarUser() {
    emit(UsuarioInitial());
  }
}
