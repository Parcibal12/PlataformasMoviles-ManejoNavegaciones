import 'package:flutter/material.dart';
import 'core/constants/app_routes.dart';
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
theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black, // Vuelve el fondo negro puro
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          iconTheme: IconThemeData(color: Color(0xFF00FF41)),
        ),
      ),
      initialRoute: AppRoutes.home,
      routes: {
        AppRoutes.home: (context) => const CentroComandoScreen(),
        AppRoutes.criptografia: (context) => const ManualCriptografiaScreen(),
      },
    );
  }
}
