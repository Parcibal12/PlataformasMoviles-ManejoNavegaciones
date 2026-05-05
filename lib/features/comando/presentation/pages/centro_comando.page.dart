import 'package:flutter/material.dart';
import 'package:manejo_navegaciones/core/constants/app_routes.dart';
import 'package:manejo_navegaciones/features/inspector/presentation/pages/inspector.page.dart';
import 'package:manejo_navegaciones/features/decodificador/presentation/pages/decodificador.page.dart';

class CentroComandoScreen extends StatefulWidget {
  const CentroComandoScreen({super.key});

  @override
  State<CentroComandoScreen> createState() => _CentroComandoScreenState();
}

class _CentroComandoScreenState extends State<CentroComandoScreen> {
  final String mensajeInterceptado = "UGxhdGFmb3JtYXMgbcOzdmlsZXM=";
  String mensajeTraducido = "A la espera de desencriptación...";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'AppDesencriptación',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.menu_book),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.criptografia);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "MENSAJE INCRIPTADO:",
              style: TextStyle(color: Color(0xFF00FF41)),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFF003B00), width: 2),
                color: Colors.black,
              ),
              child: Text(
                mensajeInterceptado,
                style: const TextStyle(
                  color: Color(0xFF00FF41),
                  fontSize: 18,
                  letterSpacing: 2,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),

            OutlinedButton.icon(
              icon: const Icon(Icons.analytics),
              label: const Text('Inspeccionar Hash'),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF00FF41),
                side: const BorderSide(color: Color(0xFF003B00)),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        InspectorScreen(cadenaRaw: mensajeInterceptado),
                  ),
                );
              },
            ),
            const Spacer(),

            const Text(
              "SALIDA DEL SISTEMA:",
              style: TextStyle(color: Color(0xFF00FF41)),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: const Color(0xFF003B00).withValues(alpha: 0.5),
                border: Border.all(color: const Color(0xFF00FF41)),
              ),
              child: Text(
                mensajeTraducido,
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton.icon(
              icon: const Icon(Icons.lock_open),
              label: const Text(
                'Ejecutar decodificador',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00FF41),
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              onPressed: () async {
                final resultado = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        DecodificadorScreen(textoSecreto: mensajeInterceptado),
                  ),
                );

                if (resultado != null) {
                  setState(() {
                    mensajeTraducido = resultado.toString();
                  });
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
