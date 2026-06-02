import 'package:estados/bloc/usuario/usuario_cubit.dart';
import 'package:estados/pages/page1_page.dart';
import 'package:estados/pages/page2_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      // Bloc Provider ->
      // MultiBlocProvider -> cuando tenemos 1 o + cubits
      providers: [BlocProvider(create: (_) => UsuarioCubit())],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Material app',
        initialRoute: 'pagina1',
        routes: {'pagina1': (_) => Page1Page(), 'pagina2': (_) => Page2Page()},
      ),
    );
  }
}
