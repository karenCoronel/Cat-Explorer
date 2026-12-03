class Cat {
  final String imageUrl;
  final String name;
  final String origin;

  Cat({required this.imageUrl, required this.name, required this.origin});

  factory Cat.fromJson(Map<String, dynamic> json) {
    final List breeds = json['breeds'] ?? [];
    final hasBreed = breeds.isNotEmpty;

    return Cat(
      imageUrl: json['url'] ?? '',
      name: hasBreed ? breeds[0]['name'] ?? 'Sin nombre' : 'Sin nombre',
      origin: hasBreed ? breeds[0]['origin'] ?? 'Desconocido' : 'Desconocido',
    );
  }
}
