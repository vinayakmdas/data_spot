import 'package:data_spot/features/products/data/datasources/product_local_datasource.dart';
import 'package:data_spot/features/products/data/datasources/product_remote_datasource.dart';
import 'package:data_spot/features/products/data/models/hive_product_model.dart';
import 'package:data_spot/features/products/data/repositories/product_repository_impl.dart';
import 'package:data_spot/features/products/domain/usecases/fetch_products_usecase.dart';
import 'package:data_spot/features/products/presentaion/bloc/bloc/products_bloc.dart';
import 'package:data_spot/features/products/presentaion/pages/product_list_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:http/http.dart' as http;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(HiveProductModelAdapter());

  await Hive.openBox<HiveProductModel>('productsBox');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ProductBloc>(
          create: (_) => ProductBloc(
            FetchProductsUseCase(
              ProductRepositoryImpl(
                remote: ProductRemoteDataSourceImpl(http.Client()),
                local: ProductLocalDataSourceImpl(
                  Hive.box<HiveProductModel>('productsBox'),
                ),
              ),
            ),
          ),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const ProductListPage(),
      ),
    );
  }
}

