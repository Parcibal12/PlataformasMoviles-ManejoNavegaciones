import 'package:flutter/material.dart';
import 'screens/centro_comando_screen.dart';
import 'screens/decodificador_screen.dart';
import 'screens/inspector_screen.dart';
import 'screens/manual_criptografia_screen.dart';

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