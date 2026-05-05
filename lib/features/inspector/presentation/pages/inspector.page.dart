import 'package:flutter/material.dart';

class InspectorScreen extends StatelessWidget {
  final String cadenaRaw;

  const InspectorScreen({super.key, required this.cadenaRaw});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inspección')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.memory, size: 80, color: Color(0xFF003B00)),
            const SizedBox(height: 20),
            const Text(
              "Tamaño del bloque:",
              style: TextStyle(color: Color(0xFF00FF41)),
            ),
            Text(
              "${cadenaRaw.length} bytes",
              style: const TextStyle(fontSize: 24, color: Colors.white),
            ),
            const SizedBox(height: 20),
            const Text(
              "Algoritmo:",
              style: TextStyle(color: Color(0xFF00FF41)),
            ),
            const Text(
              "Base64 estándar",
              style: TextStyle(fontSize: 24, color: Colors.white),
            ),
            const SizedBox(height: 40),
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF00FF41),
                side: const BorderSide(color: Color(0xFF00FF41)),
              ),
              child: const Text('Desconectar'),
            ),
          ],
        ),
      ),
    );
  }
}
