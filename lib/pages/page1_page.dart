import 'package:estados/bloc/usuario/usuario_cubit.dart';
import 'package:estados/models/user.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Page1Page extends StatelessWidget {
  const Page1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pagina 1'),
        actions: [
          IconButton(
            onPressed: () => context.read<UsuarioCubit>().borrarUser(),
            icon: Icon(Icons.exit_to_app),
          ),
        ],
      ),

      // Bloc Builder -> al cambiar el estado, se van a disparar todos los bloc builders que tengamos
      body: BodyScaffold(),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, 'pagina2'),
        child: Icon(Icons.accessibility_new),
      ),
    );
  }
}

class BodyScaffold extends StatelessWidget {
  const BodyScaffold({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UsuarioCubit, UsuarioState>(
      builder: (_, state) {
        if (state is UsuarioInitial) {
          return Center(child: Text('No hay información del usuario'));
        } else if (state is UsuarioActivo) {
          //
          return InfoUser(usuario: state.user);
        } else {
          return Center(child: Text('No hay información del usuario'));
        }
        // switch (state.runtimeType) {
        //   case UsuarioInitial:
        //     Center(child: Text('No hay información del usuario'));
        //     //  para evitar que continue con la siguiente linea (break)
        //     break;
        //   case UsuarioActivo:
        //     InfoUser(usuario: (state as UsuarioActivo).user);
        //     break;
        //   default:
        //     return Center(child: Text('No hay información del usuario'));
        // }
        // return Center(child: Text('No hay información del usuario'));
      },
    );
  }
}

class InfoUser extends StatelessWidget {
  final User usuario;
  const InfoUser({super.key, required this.usuario});

  @override
  Widget build(BuildContext context) {
    return Container(
      // que tome todo el alto y ancho que pueda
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
          ListTile(title: Text('Name: ${usuario.name}')),
          ListTile(title: Text('Age: ${usuario.age}')),

          Text(
            'Profesiones',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Divider(),
          ...usuario.proffesions.map((prof) => ListTile(title: Text(prof))),
        ],
      ),
    );
  }
}
