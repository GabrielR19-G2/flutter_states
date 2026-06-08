import 'package:meta/meta.dart'; // mas ligero que materia -> immutable
import 'package:estados/models/user.dart';
import 'package:bloc/bloc.dart';

part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  UserBloc() : super(const UserInitialState()) {
    on<ActivateUser>((event, emit) => emit(UserSetState(event.user)));

    on<ChangeUserAge>((event, emit) {
      print('change user age called');
      // si no hay usuario activo/establecido.
      if (!state.existUser) return;
      // mutando estado (No se debe de hacer), procurar generar nuevo estado
      // state.user!.age = event.age;

      // emitiendo nuevo estado
      emit(UserSetState(state.user!.copyWith(age: event.age)));
    });

    on<AddProfession>((event, emit) {
      if (!state.existUser) return;
      // ...state.user!.proffesions.add( event.profession);
      // final List<String> listaProfessions = state.user!.proffesions;
      //  extraer y añadir profesion
      final List<String> listaProfessions = [
        ...state.user!.proffesions,
        event.profession,
      ];
      // listaProfessions.add(event.profession);
      emit(UserSetState(state.user!.copyWith(proffesions: listaProfessions)));
    });

    /// evento para regresar al estado inicial
    on<DeleteUser>((event, emit) => emit(const UserInitialState()));
  }
}
