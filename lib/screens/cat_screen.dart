
import 'package:equipos_deportivos/widgets/cat_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../stores/cat_store.dart';

class CatScreen extends StatefulWidget {
  const CatScreen({super.key});

  @override
  State<CatScreen> createState() => _CatScreenState();
}

class _CatScreenState extends State<CatScreen> {
  final store = CatStore();

  final PageController _pageController =
      PageController(viewportFraction: 0.85);

  @override
  void initState() {
    super.initState();
    store.fetchCats();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Razas de Gato',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color.fromARGB(255, 91, 4, 120),
        centerTitle: true,
      ),

      body: Observer(
        builder: (_) {

          // Mostrar indicador mientras carga
          if (store.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // Mostrar mensaje si no hay resultados
          if (store.cats.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 60,
                      color: Colors.deepPurple,
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'No hay razas disponibles',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      'Comprueba que el servidor esté activo '
                      'e inténtalo nuevamente.',
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 20),

                    ElevatedButton.icon(
                      onPressed: () {
                        store.fetchCats();
                      },
                      icon: const Icon(Icons.refresh),
                      label: const Text('Reintentar'),
                    ),
                  ],
                ),
              ),
            );
          }

          // Mostrar las tarjetas de gatos
          return PageView.builder(
            itemCount: store.cats.length,
            controller: _pageController,
            itemBuilder: (context, index) {
              final cat = store.cats[index];
              return CatCard(cat: cat);
            },
          );
        },
      ),
    );
  }
}
