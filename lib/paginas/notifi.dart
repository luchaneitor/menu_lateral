import 'package:flutter/material.dart';

class NotificacionesPage extends StatelessWidget {
  const NotificacionesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final notificaciones = [
      {'icono': Icons.message, 'texto': 'GALAHAD_09 te mandó un mensaje'},
      {
        'icono': Icons.update,
        'texto': '¡Hay una nueva actualización de Fortnite!',
      },
      {
        'icono': Icons.new_releases,
        'texto': 'Novedades: Nuevos juegos agregados a la tienda ¡Corre!',
      },
      {
        'icono': Icons.people,
        'texto': 'Erick_pitusa te envió una solicitud de amistad',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notificaciones', textAlign: TextAlign.center),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(105, 33, 26, 3),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: notificaciones.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final noti = notificaciones[index];
          return Card(
            elevation: 2,
            child: ListTile(
              leading: Icon(
                noti['icono'] as IconData,
                color: const Color.fromARGB(255, 0, 35, 101),
                size: 32,
              ),
              title: Text(
                noti['texto'] as String,
                style: const TextStyle(fontSize: 16),
              ),
            ),
          );
        },
      ),
    );
  }
}
