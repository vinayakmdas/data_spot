import 'package:hive/hive.dart';
import '../models/hive_product_model.dart';

abstract class ProductLocalDataSource {
  Future<void> cacheProducts(List<HiveProductModel> products);
  Stream<List<HiveProductModel>> watchProducts();
  Future<void> clearProducts();
}

class ProductLocalDataSourceImpl implements ProductLocalDataSource {
  final Box<HiveProductModel> box;

  ProductLocalDataSourceImpl(this.box);

  @override
  Future<void> cacheProducts(List<HiveProductModel> products) async {
    for (final product in products) {
      await box.put(product.id, product);
    }
  }

  @override
  Stream<List<HiveProductModel>> watchProducts() {
    return box.watch().map((_) => box.values.toList());
  }

  @override
  Future<void> clearProducts() async {
    await box.clear();
  }
}
