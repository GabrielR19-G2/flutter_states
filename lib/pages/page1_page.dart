import 'package:estados/models/user.dart';
import 'package:estados/services/usuario_service.dart';
import 'package:flutter/material.dart';

class Page1Page extends StatelessWidget {
  const Page1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Pagina 1')),
      body: StreamBuilder(
        stream: usuarioService.usuarioStream,
        builder: (BuildContext context, AsyncSnapshot<User> snapshot) {
          return snapshot.hasData
              ? InfoUser(user: usuarioService.user)
              : Center(child: Text('No hay información del usuario'));
          // Container(
          //   child: usuarioService.existeUser
          //      ,
          // );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, "pagina2"),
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
          ListTile(title: Text('Name: ${user.name}')),
          ListTile(title: Text('Age: ${user.age}')),

          Text(
            'Profesiones',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Divider(),
          ListTile(title: Text('Profesion 1: ')),
          ListTile(title: Text('Profesion 2: ')),
          ListTile(title: Text('Profesion 3: ')),
        ],
      ),
    );
  }
}
