import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:estados/models/user.dart';
import 'package:estados/bloc/user/user_bloc.dart';

class Page2Page extends StatelessWidget {
  const Page2Page({super.key});

  @override
  Widget build(BuildContext context) {
    final userBloc = BlocProvider.of<UserBloc>(context, listen: false);
    return Scaffold(
      appBar: AppBar(title: Text('Pagina 2')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MaterialButton(
              color: Colors.blue,
              onPressed: () {
                final newUser = User(
                  name: "Gabriel",
                  age: 23,
                  proffesions: ['Mobile Dev'],
                );
                // add -> Disparar eventos
                userBloc.add(ActivateUser(newUser));
                // context.read<UserBloc>().add(ActivateUser(user));
              },
              child: Text(
                'Establecer usuario',
                style: TextStyle(color: Colors.white),
              ),
            ),
            MaterialButton(
              color: Colors.blue,
              onPressed: () {
                userBloc.add(ChangeUserAge(24));
              },
              child: Text(
                'Cambiar edad',
                style: TextStyle(color: Colors.white),
              ),
            ),
            MaterialButton(
              color: Colors.blue,
              onPressed: () {
                if (!userBloc.state.existUser) return;
                userBloc.add(
                  AddProfession(
                    "${userBloc.state.user!.proffesions.length + 1} profession",
                  ),
                );
              },
              child: Text(
                'Añadir profesion',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
