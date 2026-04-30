import 'package:flutter/material.dart';
import 'screens/centro_comando_screen.dart';
import 'screens/manual_criptografia_screen.dart';

void main() {
  runApp(const EnigmaApp());
}

class EnigmaApp extends StatelessWidget {
  const EnigmaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Máquina Enigma',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF003B00),
          foregroundColor: Color(0xFF00FF41),
          elevation: 0,
        ),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF008F11),
          secondary: Color(0xFF003B00),
        ),
        fontFamily: 'Courier',
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const CentroComandoScreen(),
        '/manual': (context) => const ManualCriptografiaScreen(),
      },
    );
  }
}