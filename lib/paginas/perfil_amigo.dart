// filepath: c:\Users\luzda\Documents\Escuela\AppsMoviles\menulateral_app\lib\paginas\perfil_amigo.dart
import 'package:flutter/material.dart';

class PerfilAmigoPage extends StatelessWidget {
  final String nombre;
  final String imagen;
  final int diasAmigos;

  const PerfilAmigoPage({
    super.key,
    required this.nombre,
    required this.imagen,
    required this.diasAmigos,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Perfil del Amigo')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(radius: 60, backgroundImage: NetworkImage(imagen)),
              const SizedBox(height: 24),
              Text(
                nombre,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Son amigos desde hace $diasAmigos días',
                style: const TextStyle(fontSize: 18),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
