import 'package:data_spot/features/products/domain/usecases/fetch_products_usecase.dart';
import 'package:data_spot/features/products/presentaion/bloc/bloc/products_event.dart';
import 'package:data_spot/features/products/presentaion/bloc/bloc/products_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final FetchProductsUseCase fetchProducts;

  int _skip = 0;
  final int _limit = 10;
  bool _isFetching = false;

  ProductBloc(this.fetchProducts) : super(ProductInitial()) {
    on<FetchProducts>(_onFetchProducts);
  }

  Future<void> _onFetchProducts(
    FetchProducts event,
    Emitter<ProductState> emit,
  ) async {
    if (_isFetching) return;

    _isFetching = true;
    emit(ProductLoading());

    try {
      await fetchProducts(
        limit: event.limit,
        skip: event.skip,
      );

      _skip += _limit;
      emit(ProductLoaded());
    } catch (e) {
      emit(ProductError(e.toString()));
    } finally {
      _isFetching = false;
    }
  }
}
