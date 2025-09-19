import 'package:flutter/material.dart';

class JuegosPage extends StatelessWidget {
  const JuegosPage({super.key});

  @override
  Widget build(BuildContext context) {
    final juegos = [
      {
        'nombre': 'Fortnite',
        'imagen':
            'https://i.pinimg.com/736x/f6/be/18/f6be183c5919f36f271f3c890f30ba3d.jpg',
      },
      {
        'nombre': 'Mortal Kombat 1',
        'imagen':
            'https://i.pinimg.com/736x/9b/d2/3c/9bd23c267c740bf0d6edc6ef2d7964c1.jpg',
      },
      {
        'nombre': 'Fallout',
        'imagen':
            'https://i.pinimg.com/1200x/fd/c1/19/fdc11970618fcaba24499ca0c2085ef5.jpg',
      },
      {
        'nombre': 'Apex Legends',
        'imagen':
            'https://i.pinimg.com/1200x/bc/93/1b/bc931b47a7edf6322785f1a6427a3653.jpg',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Juegos'),
        backgroundColor: const Color.fromARGB(255, 202, 206, 213),
      ),
      backgroundColor: const Color.fromARGB(255, 234, 234, 234),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.only(bottom: 16.0),
              child: Text(
                '¡Disfrútalos!',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 0, 0, 0),
                ),
              ),
            ),
            Expanded(
              child: GridView.builder(
                itemCount: juegos.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 18,
                  crossAxisSpacing: 18,
                  childAspectRatio: 0.85,
                ),
                itemBuilder: (context, index) {
                  final juego = juegos[index];
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 6,
                          offset: Offset(2, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(18),
                            topRight: Radius.circular(18),
                          ),
                          child: Image.network(
                            juego['imagen']!,
                            height: 90,
                            width: double.infinity,
                            fit: BoxFit.contain,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text(
                            juego['nombre']!,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 17,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10.0),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              minimumSize: const Size(100, 36),
                            ),
                            onPressed: () {},
                            child: const Text('Jugar'),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
