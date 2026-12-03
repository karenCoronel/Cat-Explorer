import 'package:flutter/material.dart';
import '../../../models/cat.dart';
import 'cat_image.dart';
import 'cat_info.dart';

class CatCard extends StatelessWidget {
  final Cat cat;

  const CatCard({super.key, required this.cat});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 60, horizontal: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Column(
        children: [
          Expanded(child: CatImage(imageUrl: cat.imageUrl)),
          CatInfo(name: cat.name, origin: cat.origin),
        ],
      ),
    );
  }
}
