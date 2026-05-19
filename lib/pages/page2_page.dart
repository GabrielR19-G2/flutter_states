import 'package:estados/models/user.dart';
import 'package:flutter/material.dart';
import 'package:estados/services/usuario_service.dart';

class Page2Page extends StatelessWidget {
  const Page2Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: StreamBuilder(
          stream: usuarioService.usuarioStream,
          // initialData: initialData,
          builder: (BuildContext context, AsyncSnapshot<User> snapshot) {
            return snapshot.hasData
                ? Text('Nombre: ${snapshot.data?.name ?? ''}')
                : Text('Pagina 2');
          },
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MaterialButton(
              color: Colors.blue,
              child: Text(
                'Establecer usuario',
                style: TextStyle(color: Colors.white),
              ),
              onPressed: () {
                usuarioService.loadUser(
                  User(
                    name: 'Gabriel',
                    age: 23,
                    proffesions: ['Mobile developer'],
                  ),
                );
              },
            ),
            MaterialButton(
              color: Colors.blue,
              onPressed: () => usuarioService.cambiarEdad(24),
              child: Text(
                'Cambiar edad',
                style: TextStyle(color: Colors.white),
              ),
            ),
            MaterialButton(
              color: Colors.blue,
              onPressed: () {},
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
