import 'package:data_spot/features/products/data/repositories/product_repository_impl.dart';


class FetchProductsUseCase {
  final ProductRepository repository;

  FetchProductsUseCase(this.repository);

  Future<void> call({
    required int limit,
    required int skip,
  }) {
    return repository.fetchAndCacheProducts(
      limit: limit,
      skip: skip,
    );
  }
}
