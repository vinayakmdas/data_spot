class ProductEntity {
  final int id;
  final String title;
  final String thumbnail;
  final double price;
  final double rating;
  final String category;
  final int stock;

  const ProductEntity({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.price,
    required this.rating,
    required this.category,
    required this.stock,
  });
}
