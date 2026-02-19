class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final String imagePath;

  const Product({required this.id, required this.name, required this.description, required this.price, required this.imagePath});
}

class ProductsCatalog {
  static const List<Product> items = [
    Product(
      id: 1,
      name: 'Celular',
      description: 'Smartphone de alto rendimiento con gran cámara.',
      price: 799.0,
      imagePath: 'assets/imagenes/celular.png',
    ),
    Product(
      id: 2,
      name: 'Computador',
      description: 'Portátil potente ideal para trabajo y estudio.',
      price: 1299.0,
      imagePath: 'assets/imagenes/computador.png',
    ),
    Product(
      id: 3,
      name: 'Plancha',
      description: 'Plancha a vapor para un planchado rápido.',
      price: 59.9,
      imagePath: 'assets/imagenes/plancha.png',
    ),
    Product(
      id: 4,
      name: 'Luces LED',
      description: 'Tira LED multicolor para ambientar espacios.',
      price: 29.9,
      imagePath: 'assets/imagenes/luces.png',
    ),
  ];

  static Product byId(int id) => items.firstWhere((e) => e.id == id);
}