import 'package:hive/hive.dart';
import '../../domain/entities/product_entity.dart';

part 'hive_product_model.g.dart';

@HiveType(typeId: 1)
class HiveProductModel extends HiveObject {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String thumbnail;

  @HiveField(3)
  final double price;

  @HiveField(4)
  final double rating;

  @HiveField(5)
  final String category;

  @HiveField(6)
  final int stock;

  HiveProductModel({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.price,
    required this.rating,
    required this.category,
    required this.stock,
  });

  /// Convert Hive model → Domain entity
  ProductEntity toEntity() {
    return ProductEntity(
      id: id,
      title: title,
      thumbnail: thumbnail,
      price: price,
      rating: rating,
      category: category,
      stock: stock,
    );
  }

  /// Convert Domain entity → Hive model
  factory HiveProductModel.fromEntity(ProductEntity entity) {
    return HiveProductModel(
      id: entity.id,
      title: entity.title,
      thumbnail: entity.thumbnail,
      price: entity.price,
      rating: entity.rating,
      category: entity.category,
      stock: entity.stock,
    );
  }
}
