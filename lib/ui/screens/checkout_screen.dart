import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/models/product.dart';
import '../../state/cart_controller.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartController>();
    final items = cart.items;
    final total = cart.total();
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: items.isEmpty
          ? const Center(child: Text('Tu carrito está vacío'))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemBuilder: (context, index) {
                final it = items[index];
                final p = ProductsCatalog.byId(it.productId);
                return ListTile(
                  leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(p.imagePath, width: 56, height: 56, fit: BoxFit.cover)),
                  title: Text(p.name),
                  subtitle: Text('x${it.quantity}  •  \$${p.price.toStringAsFixed(2)}'),
                  trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                    IconButton(onPressed: () => cart.decrement(p), icon: const Icon(Icons.remove_circle_outline)),
                    IconButton(onPressed: () => cart.add(p), icon: const Icon(Icons.add_circle_outline)),
                  ]),
                );
              },
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemCount: items.length,
            ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: Theme.of(context).colorScheme.surfaceContainerHighest),
        child: Row(
          children: [
            Expanded(child: Text('Total: \$${total.toStringAsFixed(2)}', style: Theme.of(context).textTheme.titleMedium)),
            if (items.isNotEmpty)
              FilledButton(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Botón pagar usado'))),
                child: const Text('Pagar'),
              ),
          ],
        ),
      ),
    );
  }
}