import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../data/models/product.dart';
import '../../state/cart_controller.dart';
import '../widgets/cart_action.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tienda'),
        actions: [
          CartAction(onTap: () => Navigator.pushNamed(context, '/checkout')),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: .76),
          itemCount: ProductsCatalog.items.length,
          itemBuilder: (context, index) {
            final product = ProductsCatalog.items[index];
            return ProductCard(
              product: product,
              onTap: () => Navigator.pushNamed(context, '/detail', arguments: product),
              onAdd: () => context.read<CartController>().add(product),
            );
          },
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(color: AppTheme.secondary.withValues(alpha: .07)),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            const Icon(Icons.info_outline),
            const SizedBox(width: 8),
            Expanded(child: Text('Explora productos y añádelos al carrito')),
            FilledButton(onPressed: () => Navigator.pushNamed(context, '/checkout'), child: const Text('Ir al carrito')),
          ],
        ),
      ),
    );
  }
}