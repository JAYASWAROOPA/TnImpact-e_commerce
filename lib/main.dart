import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/api/auth_api.dart';
import 'core/api/product_api.dart';
import 'core/services/auth_service.dart';
import 'core/services/cart_service.dart';
import 'ui/screens/home_screen.dart';
import 'ui/theme/app_theme.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        // APIs Layer
        Provider<ProductApi>(create: (_) => ProductApi()),
        Provider<AuthApi>(create: (_) => AuthApi()),
        
        // State Management Services Layer
        ChangeNotifierProvider<CartService>(create: (_) => CartService()),
        ChangeNotifierProvider<AuthService>(create: (_) => AuthService()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Anti-Gravity Flutter',
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}
