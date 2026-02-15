class Product {
  final String name;
  final int price;
  final String image;
  final String description;
  final bool isBestSeller;

  Product({
    required this.name,
    required this.price,
    required this.image,
    required this.description,
    this.isBestSeller = false,
  });
}
