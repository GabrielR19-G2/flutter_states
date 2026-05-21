import 'package:estados/models/user.dart';
import 'package:estados/services/service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Page2Page extends StatelessWidget {
  const Page2Page({super.key});

  @override
  Widget build(BuildContext context) {
    // al estar dentro de metodos, listen tiene que estar en false
    // final usuarioService = Provider.of<UsuarioService>(context, listen: false);
    // listen:true por defecto
    final usuarioService = Provider.of<UsuarioService>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          usuarioService.existeUsuario
              ? '${usuarioService.user?.name}'
              : 'Pagina 2',
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MaterialButton(
              color: Colors.blue,
              onPressed: () {
                final newUser = User(
                  name: 'Gabriel Ramos',
                  age: 23,
                  proffesions: ['Mobile developer', 'Calisthenic athlete'],
                );
                usuarioService.usuario = newUser;
              },
              child: Text(
                'Establecer usuario',
                style: TextStyle(color: Colors.white),
              ),
            ),
            MaterialButton(
              color: Colors.blue,
              onPressed: () {
                usuarioService.cambiarEdad(24);
              },
              child: Text(
                'Cambiar edad',
                style: TextStyle(color: Colors.white),
              ),
            ),
            MaterialButton(
              color: Colors.blue,
              onPressed: () {
                usuarioService.agregarProfesion();
              },
              child: Text(
                'Añadir profesion',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, 'pagina1'),
        child: Icon(Icons.settings_accessibility_outlined),
      ),
    );
  }
}
