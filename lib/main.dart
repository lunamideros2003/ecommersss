import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'data/repositories/cart_repository.dart';
import 'state/cart_controller.dart';
import 'ui/screens/checkout_screen.dart';
import 'ui/screens/home_screen.dart';
import 'ui/screens/product_detail_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartController(SqliteCartRepository())..load()),
      ],
      child: MaterialApp(
        title: 'Ecommerce',
        theme: AppTheme.light,
        routes: {
          '/': (_) => const HomeScreen(),
          '/detail': (_) => const ProductDetailScreen(),
          '/checkout': (_) => const CheckoutScreen(),
        },
      ),
    );
  }
}
