enum ProductKind { bag, bottle, light, notebook }

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.kind,
  });

  final String id;
  final String name;
  final String category;
  final int price;
  final ProductKind kind;
}
