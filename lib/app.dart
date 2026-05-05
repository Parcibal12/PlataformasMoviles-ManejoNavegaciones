import 'package:flutter/material.dart';
import 'features/comando/presentation/pages/centro_comando.page.dart';
import 'features/decodificador/presentation/pages/decodificador.page.dart';
import 'features/inspector/presentation/pages/inspector.page.dart';
import 'features/criptografia/presentation/pages/manual_criptografia.page.dart';


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Manejo Navegaciones',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: '/', 
      routes: {
        '/': (context) => const CentroComandoScreen(),
        '/decodificador': (context) => const DecodificadorScreen(),
        '/inspector': (context) => const InspectorScreen(),
        '/criptografia': (context) => const ManualCriptografiaScreen(),
      },
    );
  }
}