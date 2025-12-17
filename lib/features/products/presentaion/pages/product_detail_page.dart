import 'package:data_spot/core/theme/app_colors.dart';
import 'package:data_spot/core/theme/app_text_styles.dart';
import 'package:data_spot/features/products/data/models/hive_product_model.dart';
import 'package:flutter/material.dart';

class ProductDetailPage extends StatelessWidget {

  final HiveProductModel  product;
  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {

    final discountPercentage = 20;
    final discountedPrice =    product.price - (product.price * discountPercentage / 100);

    return  Scaffold(

      body:  Column(
        children: [
          // Product Image Section
          Expanded(
            flex: 2,
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(30),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(30),
                    ),
                    child: Image.network(
                      product.thumbnail,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                Positioned(
                  top: MediaQuery.of(context).padding.top + 10,
                  left: 16,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Product Details
          Expanded(
            flex: 3,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.category.toUpperCase(),
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.accent,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),

                    Text(
                      product.title,
                      style: AppTextStyles.headingLarge.copyWith(fontSize: 24),
                    ),
                    const SizedBox(height: 12),

                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber),
                        const SizedBox(width: 6),
                        Text(product.rating.toStringAsFixed(1)),
                        const SizedBox(width: 6),
                        Text('(${product.stock} reviews)'),
                      ],
                    ),
                    const SizedBox(height: 24),

                    Text('Price', style: AppTextStyles.caption),
                    const SizedBox(height: 8),

                    Row(
                      children: [
                        Text(
                          '\$${product.price}',
                          style: AppTextStyles.bodyMedium.copyWith(
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          '\$${discountedPrice.toStringAsFixed(2)}',
                          style: AppTextStyles.price.copyWith(fontSize: 28),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    Text('Description', style: AppTextStyles.headingSmall),
                    const SizedBox(height: 12),
                    Text(
                      'High quality ${product.category} product.',
                      style: AppTextStyles.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}