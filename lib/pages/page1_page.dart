import 'package:estados/models/user.dart';
import 'package:estados/services/service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Page1Page extends StatelessWidget {
  const Page1Page({super.key});

  @override
  Widget build(BuildContext context) {
    // listen -> estar pendiente a cambios y redibujar
    final usuarioService = Provider.of<UsuarioService>(context, listen: true);

    return Scaffold(
      appBar: AppBar(
        title: Text('Pagina 1'),
        actions: [
          IconButton(
            onPressed: usuarioService.removerUsuario,
            icon: Icon(Icons.exit_to_app),
          ),
        ],
      ),
      body: usuarioService.existeUsuario
          ? InfoUser(usuario: usuarioService.user)
          : Center(child: Text('No hay usuario seleccionado')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, 'pagina2'),
        child: Icon(Icons.accessibility_new),
      ),
    );
  }
}

class InfoUser extends StatelessWidget {
  const InfoUser({super.key, required this.usuario});

  final User? usuario;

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
          ListTile(title: Text('Name: ${usuario?.name}')),
          ListTile(title: Text('Age: ${usuario?.age}')),

          Text(
            'Profesiones',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Divider(),
          // ListTile(title: Text('Profesion 1: ')),

          // destructuracion de un arreglo
          ...?usuario?.proffesions.map((proffesion) {
            return ListTile(title: Text(proffesion));
          }),
        ],
      ),
    );
  }
}
