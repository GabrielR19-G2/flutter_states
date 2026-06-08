import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:estados/models/user.dart';
import 'package:estados/bloc/user/user_bloc.dart';

class Page1Page extends StatelessWidget {
  const Page1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pagina 1'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () {
              BlocProvider.of<UserBloc>(
                context,
                listen: false,
              ).add(DeleteUser());
            },
          ),
        ],
      ),
      // BlocBuilder -> construye basado en los cambios del state
      // si hay cambios en el state, va a redibujar.
      body: BlocBuilder<UserBloc, UserState>(
        // bloc -> lazy ->
        // buildWhen -> cuando el state tenga cierta variable, redibujar o no hacer nada. Para ahorrar renderizados innecesarios.
        builder: (_, state) {
          return state.existUser
              ? InfoUser(user: state.user!)
              : const Center(child: Text("No hay información de usuario"));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, 'pagina2'),
        child: Icon(Icons.accessibility_new),
      ),
    );
  }
}

class InfoUser extends StatelessWidget {
  final User user;
  const InfoUser({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: EdgeInsets.all(20),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'General',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          Divider(),
          ListTile(title: Text('Name: ${user.name}')),
          ListTile(title: Text('Age: ${user.age}')),

          Text(
            'Profesiones',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Divider(),
          ...user.proffesions.map((proff) => ListTile(title: Text(proff))),
        ],
      ),
    );
  }
}
