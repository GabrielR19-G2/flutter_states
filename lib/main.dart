import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:estados/bloc/user/user_bloc.dart';

import 'package:estados/pages/page1_page.dart';
import 'package:estados/pages/page2_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // inicializar la instancia de bloc
        BlocProvider(create: (_) => UserBloc()),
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
