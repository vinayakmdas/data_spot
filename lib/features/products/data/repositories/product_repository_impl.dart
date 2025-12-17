
import 'package:data_spot/features/products/data/datasources/product_local_datasource.dart';
import 'package:data_spot/features/products/data/datasources/product_remote_datasource.dart';

import '../../domain/entities/product_entity.dart';

import '../models/hive_product_model.dart';





abstract class ProductRepository {
  /// Stream products from local database
  Stream<List<ProductEntity>> watchProducts();

  /// Fetch from API and save to local DB
  Future<void> fetchAndCacheProducts({
    required int limit,
    required int skip,
  });
}


class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remote;
  final ProductLocalDataSource local;

  ProductRepositoryImpl({
    required this.remote,
    required this.local,
  });

  @override
  Stream<List<ProductEntity>> watchProducts() {
    return local.watchProducts().map(
          (list) => list.map((e) => e.toEntity()).toList(),
        );
  }

  @override
  Future<void> fetchAndCacheProducts({
    required int limit,
    required int skip,
  }) async {
    final models = await remote.fetchProducts(
      limit: limit,
      skip: skip,
    );

    final hiveModels = models
        .map((e) => HiveProductModel.fromEntity(e.toEntity()))
        .toList();

    await local.cacheProducts(hiveModels);
  }
}
