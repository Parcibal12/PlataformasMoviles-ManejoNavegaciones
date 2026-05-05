import 'package:flutter/material.dart';

class ManualCriptografiaScreen extends StatelessWidget {
  const ManualCriptografiaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Archivos del Sistema')),
      body: ListView(
        padding: const EdgeInsets.all(20.0),
        children: [
          const Text(
            "PROTOCOLO BASE64",
            style: TextStyle(
              color: Color(0xFF00FF41),
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(15),
            color: const Color(0xFF003B00).withOpacity(0.2),
            child: const Text(
              "El esquema de codificación Base64 convierte datos binarios (como imágenes o archivos) en una cadena de texto ASCII estándar.\n\n"
              "En este sistema, utilizamos la librería nativa de Dart para procesar el string interceptado y pasarlo por un decodificador UTF-8 para recuperar los caracteres especiales y acentos exactos.",
              style: TextStyle(
                color: Colors.white70,
                height: 1.6,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
