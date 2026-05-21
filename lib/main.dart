import 'package:estados/pages/page1_page.dart';
import 'package:estados/pages/page2_page.dart';
import 'package:estados/services/service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // arreglo de changenotifiers providers
        // forma en la cual se va a instanciar la clase
        // create -> lo que se va a disparar cuando se necesite la instancia del provider
        // lazy -> true por defecto, false -> Crear la instancia tan pronto se crea la instancia en cuanto sea necesario
        ChangeNotifierProvider(create: (_) => UsuarioService()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Material app',
        initialRoute: 'pagina1',
        routes: {'pagina1': (_) => Page1Page(), 'pagina2': (_) => Page2Page()},
      ),
    );
  }
}
