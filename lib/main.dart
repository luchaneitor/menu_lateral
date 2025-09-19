import 'package:flutter/material.dart';
import 'dart:io'; // Agrega este import
import 'paginas/amigos.dart'; // pagina de amigos
import 'paginas/juegos.dart'; // <-- Importa la página de juegos
import 'paginas/notifi.dart'; // pagina de notificaciones
import 'paginas/perfil.dart'; // <-- pagina del perfil con formulario

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Menú lateral', home: const HomePage());
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Container(
          color: const Color.fromARGB(255, 11, 15, 16),
          child: Column(
            children: [
              Container(
                width: 200,
                height: 200,
                margin: const EdgeInsets.all(15),
                child: Image.network(
                  "https://i.pinimg.com/736x/34/f8/8e/34f88edcf609639f50a96b307045efd5.jpg",
                ),
              ),
              const Text(
                "¡Bienvenido de nuevo @Luch4s!",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Roboto',
                ),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.person, color: Colors.white),
                title: const Text(
                  'Mi perfil',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (_) => const PerfilPage()));
                },
              ),
              ListTile(
                leading: const Icon(Icons.notifications, color: Colors.white),
                title: const Text(
                  'Notificaciones',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const NotificacionesPage(),
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.people, color: Colors.white),
                title: const Text(
                  'Amigos',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (_) => const AmigosPage()));
                },
              ),
              ListTile(
                leading: const Icon(Icons.games, color: Colors.white),
                title: const Text(
                  'Juegos',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (_) => const JuegosPage()));
                },
              ),
              const Spacer(),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.white),
                title: const Text(
                  'Cerrar sesión',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  exit(0); // Esto cierra la app
                },
              ),
            ],
          ),
        ),
      ),
      appBar: AppBar(title: const Text('LexEndGame')),
      body: Stack(
        children: [
          // Fondo con imagen
          SizedBox.expand(
            child: Image.network(
              'https://i.pinimg.com/1200x/d3/5e/f0/d35ef0d5b942b3f5d6e73fe768dee047.jpg',
              fit: BoxFit.cover,
            ),
          ),
          Container(
            color: Colors.black.withOpacity(0.7), // Oscurece el fondo
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 12.0,
              vertical: 24.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Novedades',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  height: 180,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _novedadWidget(
                        titulo: 'Fortnite',
                        descripcion: 'Nueva temporada disponible.',
                        imagen:
                            'https://i.pinimg.com/1200x/09/f3/3f/09f33f47505387ed15e4766a26314d8b.jpg',
                      ),
                      _novedadWidget(
                        titulo: 'Mortal Kombat 1',
                        descripcion: '¡Nuevos personajes!',
                        imagen:
                            'https://i.pinimg.com/1200x/83/c8/e7/83c8e7ea620fb45616e4f23416fcadc3.jpg',
                      ),
                      _novedadWidget(
                        titulo: 'Fallout',
                        descripcion: 'Serie ya disponible.',
                        imagen:
                            'https://i.pinimg.com/1200x/12/46/1f/12461fe64aaafcb439d34c53671bf137.jpg',
                      ),
                      _novedadWidget(
                        titulo: 'Apex Legends',
                        descripcion: 'Nuevo mapa y armas.',
                        imagen:
                            'https://i.pinimg.com/736x/cb/a1/4a/cba14aeabfd8eab93973281419299042.jpg',
                      ),
                      _novedadWidget(
                        titulo: 'Among Us',
                        descripcion: 'Actualización de roles.',
                        imagen:
                            'https://i.pinimg.com/736x/c6/87/c7/c687c7710840a8b4bdc3c1efc7ea9dda.jpg',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                const Text(
                  'Parte de la comunidad',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.1,
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView(
                    children: [
                      _posterWidget(
                        'https://i.pinimg.com/736x/f9/86/a4/f986a4443ef798bb612b64881850267b.jpg',
                      ),
                      const SizedBox(height: 16),
                      _posterWidget(
                        'https://i.pinimg.com/736x/aa/e5/3b/aae53b73566167a80d6bf99510264f64.jpg',
                      ),
                      const SizedBox(height: 16),
                      _posterWidget(
                        'https://i.pinimg.com/736x/4b/06/9c/4b069c2b6a9ee1121816020024873792.jpg',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Agrega esta función fuera de la clase HomePage, pero en el mismo archivo:
Widget _novedadWidget({
  required String titulo,
  required String descripcion,
  required String imagen,
}) {
  return Container(
    width: 150,
    margin: const EdgeInsets.only(right: 16),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.9),
      borderRadius: BorderRadius.circular(18),
      boxShadow: [
        BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(2, 2)),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(18),
            topRight: Radius.circular(18),
          ),
          child: Image.network(
            imagen,
            height: 90,
            width: 150,
            fit: BoxFit.cover,
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            titulo,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Text(
            descripcion,
            style: const TextStyle(fontSize: 13, color: Colors.black87),
          ),
        ),
      ],
    ),
  );
}

// Agrega esta función fuera de la clase HomePage, pero en el mismo archivo:
Widget _posterWidget(String url) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(18),
    child: Image.network(
      url,
      height: 180,
      width: double.infinity,
      fit: BoxFit.cover,
    ),
  );
}
