import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../../domain/usecases/list_products.dart';
import '../widgets/product_card.dart';
import 'product_form_page.dart';

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});
  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  String sortBy = 'createdAt';
  String searchGtin = '';
  @override
  Widget build(BuildContext context) {
    final repo = context.read<ProductRepository>();
    final usecase = ListProducts(repo);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Товары'),
        actions: [
          DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: sortBy,
              items: const [
                DropdownMenuItem(
                  value: 'createdAt',
                  child: Text('Сорт: по дате'),
                ),
                DropdownMenuItem(
                  value: 'name',
                  child: Text('Сорт: по названию'),
                ),
              ],
              onChanged: (v) => setState(() => sortBy = v ?? 'createdAt'),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Поиск по GTIN',
              ),
              onChanged: (v) => setState(() => searchGtin = v),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final changed = await Navigator.push<bool>(
            context,
            MaterialPageRoute(builder: (_) => const ProductFormPage()),
          );
          if (changed == true) setState(() {}); // 👈 обновляем список
        },
        label: const Text('Добавить'),
        icon: const Icon(Icons.add),
      ),
      body: FutureBuilder<List<Product>>(
        future: usecase(sortBy: sortBy, searchGtin: searchGtin),
        builder: (_, snap) {
          if (!snap.hasData)
            return const Center(child: CircularProgressIndicator());
          final items = snap.data!;
          if (items.isEmpty) return const Center(child: Text('Пусто'));
          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (_, i) => ProductCard(product: items[i]),
          );
        },
      ),
    );
  }
}
