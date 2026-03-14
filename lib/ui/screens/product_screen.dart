import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/models/product.dart';
import '../../core/services/cart_service.dart';
import '../../core/utils/helpers.dart';
import '../components/app_button.dart';
import '../components/cart_badge.dart';
import '../theme/app_theme.dart';
import 'cart_screen.dart';

class ProductScreen extends StatelessWidget {
  final Product product;

  const ProductScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.title),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CartBadge(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CartScreen()),
                );
              },
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 300,
              color: Colors.white,
              padding: const EdgeInsets.all(AppTheme.spacingMedium),
              child: Image.network(
                product.image,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported, size: 100),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppTheme.spacingMedium),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppTheme.secondaryColor.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      product.category.toUpperCase(),
                      style: const TextStyle(
                        color: AppTheme.secondaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppTheme.spacingSmall),
                  Text(
                    product.title,
                    style: AppTheme.headingStyle,
                  ),
                  const SizedBox(height: AppTheme.spacingSmall),
                  Text(
                    Helpers.formatCurrency(product.price),
                    style: AppTheme.headingStyle.copyWith(
                      color: AppTheme.primaryColor,
                      fontSize: 28,
                    ),
                  ),
                  const SizedBox(height: AppTheme.spacingLarge),
                  const Text('Description', style: AppTheme.subheadingStyle),
                  const SizedBox(height: AppTheme.spacingSmall),
                  Text(
                    product.description.isEmpty ? 'No description available.' : product.description,
                    style: AppTheme.bodyStyle.copyWith(height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.spacingMedium),
          child: AppButton(
            text: 'Add to Cart',
            onPressed: () {
              Provider.of<CartService>(context, listen: false).addToCart(product);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${product.title} added to cart')),
              );
            },
          ),
        ),
      ),
    );
  }
}
