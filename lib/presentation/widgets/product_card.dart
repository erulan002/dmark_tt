import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../products/product_form_page.dart';
import '../widgets/confirm_dialog.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final repo = context.read<ProductRepository>();
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: const Icon(Icons.inventory_2),
        title: Text(product.name),
        subtitle: Text(
          'GTIN: ${product.gtin}\nЦена: ${product.price.toStringAsFixed(2)}\nСоздан: ${product.createdAt.toLocal()}',
        ),
        isThreeLine: true,
        trailing: PopupMenuButton<String>(
          onSelected: (v) async {
            if (v == 'edit') {
              final changed = await Navigator.push<bool>(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductFormPage(initial: product),
                ),
              );
              if (changed == true && context.mounted) {
                (context as Element).markNeedsBuild();
              }
            } else if (v == 'delete') {
              final ok = await showDialog<bool>(
                context: context,
                builder: (_) => const ConfirmDialog(
                  title: 'Удалить товар?',
                  message: 'Действие можно отменить через восстановление.',
                ),
              );
              if (ok == true) await repo.softDelete(product.gtin);
            }
          },
          itemBuilder: (ctx) => const [
            PopupMenuItem(value: 'edit', child: Text('Редактировать')),
            PopupMenuItem(value: 'delete', child: Text('Удалить')),
          ],
        ),
      ),
    );
  }
}
