import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/api/product_api.dart';
import '../../core/models/product.dart';
import '../../core/services/cart_service.dart';
import '../components/cart_badge.dart';
import '../components/product_card.dart';
import '../components/search_bar.dart';
import '../theme/app_theme.dart';
import 'cart_screen.dart';
import 'product_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Product>> futureProducts;
  List<Product> _allProducts = [];
  List<Product> _filteredProducts = [];

  @override
  void initState() {
    super.initState();
    _fetchProducts();
  }

  void _fetchProducts() {
    final productApi = Provider.of<ProductApi>(context, listen: false);
    futureProducts = productApi.fetchProducts().then((products) {
      setState(() {
        _allProducts = products;
        _filteredProducts = products;
      });
      return products;
    });
  }

  void _filterProducts(String query) {
    if (query.isEmpty) {
      setState(() {
        _filteredProducts = _allProducts;
      });
    } else {
      setState(() {
        _filteredProducts = _allProducts
            .where((p) => p.title.toLowerCase().contains(query.toLowerCase()) || 
                          p.category.toLowerCase().contains(query.toLowerCase()))
            .toList();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Determine crossAxisCount based on screen size for responsiveness
    int crossAxisCount = 2;
    if (AppTheme.isTablet(context)) crossAxisCount = 3;
    if (AppTheme.isDesktop(context)) crossAxisCount = 4;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Store', style: TextStyle(fontWeight: FontWeight.bold)),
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
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppTheme.spacingMedium),
            child: CustomSearchBar(
              hintText: 'Search products or categories...',
              onChanged: _filterProducts,
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Product>>(
              future: futureProducts,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error_outline, size: 48, color: AppTheme.errorColor),
                        const SizedBox(height: AppTheme.spacingMedium),
                        Text('Failed to load products', style: AppTheme.headingStyle),
                        Text('${snapshot.error}', style: AppTheme.bodyStyle, textAlign: TextAlign.center),
                        const SizedBox(height: AppTheme.spacingMedium),
                        ElevatedButton(
                          onPressed: () => setState(() { _fetchProducts(); }),
                          child: const Text('Retry'),
                        )
                      ],
                    ),
                  );
                } else if (!snapshot.hasData || _allProducts.isEmpty) {
                  return const Center(child: Text('No products found', style: AppTheme.subheadingStyle));
                }

                if (_filteredProducts.isEmpty) {
                   return const Center(child: Text('No products match your search.', style: AppTheme.subheadingStyle));
                }

                return GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingMedium),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    childAspectRatio: 0.65,
                    crossAxisSpacing: AppTheme.spacingSmall,
                    mainAxisSpacing: AppTheme.spacingSmall,
                  ),
                  itemCount: _filteredProducts.length,
                  itemBuilder: (context, index) {
                    final product = _filteredProducts[index];
                    return ProductCard(
                      product: product,
                      onAdd: () {
                        Provider.of<CartService>(context, listen: false).addToCart(product);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${product.title} added to cart')),
                        );
                      },
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => ProductScreen(product: product)),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
