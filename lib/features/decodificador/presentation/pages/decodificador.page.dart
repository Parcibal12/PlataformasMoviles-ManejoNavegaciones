import 'package:flutter/material.dart';
import 'dart:convert';

class DecodificadorScreen extends StatelessWidget {
  final String textoSecreto;

  const DecodificadorScreen({super.key, required this.textoSecreto});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inyección de código')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.admin_panel_settings,
                size: 60,
                color: Color(0xFF00FF41),
              ),
              const SizedBox(height: 20),
              const Text(
                'Sistema preparado para vulnerar la cadena usando librería dart:convert.',
                style: TextStyle(fontSize: 16, color: Color(0xFF00FF41)),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),

              ElevatedButton.icon(
                icon: const Icon(Icons.terminal),
                label: const Text('(Base64)'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF003B00),
                  foregroundColor: const Color(0xFF00FF41),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 15,
                  ),
                  side: const BorderSide(color: Color(0xFF00FF41)),
                ),
                onPressed: () {
                  try {
                    String textoNormalizado = textoSecreto.trim().replaceAll('\n', '').replaceAll('\r', '');

                    int paddingFaltante = textoNormalizado.length % 4;
                    if (paddingFaltante > 0) {
                      textoNormalizado += '=' * (4 - paddingFaltante);
                    }

                    List<int> bytesDecodificados = base64Decode(textoNormalizado);
                    String textoLimpio = utf8.decode(bytesDecodificados);

                    Navigator.pop(context, ">> $textoLimpio");
                    
                  } catch (e) {
                    Navigator.pop(context, ">> [ERROR]: Formato Base64 inválido");
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}