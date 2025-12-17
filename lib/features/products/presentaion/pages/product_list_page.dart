import 'package:data_spot/core/theme/app_text_styles.dart';
import 'package:data_spot/features/products/presentaion/bloc/bloc/products_bloc.dart';
import 'package:data_spot/features/products/presentaion/bloc/bloc/products_event.dart';
import 'package:data_spot/features/products/presentaion/bloc/bloc/products_state.dart';
import 'package:data_spot/features/products/presentaion/pages/product_detail_page.dart';
import 'package:data_spot/features/products/presentaion/widget/product_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/models/hive_product_model.dart';


class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  final int _limit = 10;

  @override
  void initState() {
    super.initState();
    context.read<ProductBloc>().add(
          const FetchProducts(limit: 10, skip: 0),
        );
  }

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<HiveProductModel>('productsBox');

    return Scaffold(
      backgroundColor: AppColors.background,
   appBar: AppBar(
  backgroundColor: AppColors.cardBackground,
  title: Text(
    "Products",
    style: AppTextStyles.headingLarge,
  ),
),
      body: BlocListener<ProductBloc, ProductState>(
        listener: (context, state) {
          if (state is ProductError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        child: StreamBuilder<List<HiveProductModel>>(
          stream: box.watch().map((_) => box.values.toList()),
          builder: (context, snapshot) {
            final products = snapshot.data ?? [];

            if (products.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: products.length,
              itemBuilder: (context, index) {
                // 🔁 Pagination trigger
                if (index == products.length - 1) {
                  context.read<ProductBloc>().add(
                        FetchProducts(
                          limit: _limit,
                          skip: products.length,
                        ),
                      );
                }

                final product = products[index];

                // Discount calculation (safe)
                final discountPercentage = 20;
                final discountedPrice =
                    product.price - (product.price * discountPercentage / 100);

                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: GestureDetector(
                    onTap: () {
                     Navigator.push(context, MaterialPageRoute(builder: (context)=>ProductDetailPage(product: product)));
                    },
                    child: ProductCard(
                      imageUrl: product.thumbnail,
                      title: product.title,
                      description: product.category,
                      rating: product.rating,
                      reviewCount: product.stock,
                      originalPrice: product.price,
                      discountedPrice: discountedPrice,
                      discountPercentage: discountPercentage,
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
