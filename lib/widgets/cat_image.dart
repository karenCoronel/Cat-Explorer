import 'package:flutter/material.dart';

class CatImage extends StatelessWidget {
  final String imageUrl;

  const CatImage({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),

        child: Image.network(
          imageUrl,
          width: 250,
          height: 180,
          fit: BoxFit.contain,
          webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
          errorBuilder: (context, error, stackTrace) {
            debugPrint("Error al cargar imagen: $error");
            debugPrint("URL de imagen: $imageUrl");
            return const Icon(Icons.broken_image);
          },
        ),
      ),
    );
  }
}
