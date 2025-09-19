import 'package:flutter/material.dart';
import 'perfil_amigo.dart'; // Importa la nueva página

class AmigosPage extends StatelessWidget {
  const AmigosPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista de amigos de ejemplo
    final amigos = [
      {
        'nombre': 'GALAHAD_09',
        'imagen':
            'https://i.pinimg.com/736x/a7/90/7f/a7907f8339dcf7c0cd97973f2c52d701.jpg',
        'dias': 120,
      },
      {
        'nombre': 'Manu_Shapes',
        'imagen':
            'https://i.pinimg.com/1200x/17/b5/c5/17b5c558b4fd26a5ca1e79a556b3768d.jpg',
        'dias': 85,
      },
      {
        'nombre': 'Jonathan_123',
        'imagen':
            'https://i.pinimg.com/736x/22/2d/1e/222d1eb9b5a7c7b89990761529d6ca99.jpg',
        'dias': 200,
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Mis Amigos')),
      body: ListView.builder(
        itemCount: amigos.length,
        itemBuilder: (context, index) {
          final amigo = amigos[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(amigo['imagen'] as String),
              radius: 35,
            ),
            title: Text(amigo['nombre'] as String),
            trailing: ElevatedButton(
              child: const Text('Ver perfil'),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => PerfilAmigoPage(
                      nombre: amigo['nombre'] as String,
                      imagen: amigo['imagen'] as String,
                      diasAmigos: amigo['dias'] as int,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
