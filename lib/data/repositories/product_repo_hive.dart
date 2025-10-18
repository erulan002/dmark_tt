import 'package:hive/hive.dart';

import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/hive_boxes.dart';

class ProductRepositoryHive implements ProductRepository {
  final Box<Product> _box = HiveBoxes.productsBox();

  @override
  Future<void> upsert(Product product) async {
    await _box.put(product.gtin, product);
  }

  @override
  Future<Product?> getByGtin(String gtin) async => _box.get(gtin);

  @override
  Future<List<Product>> list({String? sortBy}) async {
    final items = _box.values.toList();
    items.sort((a, b) {
      switch (sortBy) {
        case 'name':
          return a.name.toLowerCase().compareTo(b.name.toLowerCase());
        case 'createdAt':
        default:
          return b.createdAt.compareTo(a.createdAt);
      }
    });
    return items.where((p) => !p.isDeleted).toList();
  }

  @override
  Future<void> softDelete(String gtin) async {
    final p = _box.get(gtin);
    if (p != null) {
      await _box.put(
        gtin,
        p.copyWith(isDeleted: true, deletedAt: DateTime.now()),
      );
    }
  }

  @override
  Future<void> restore(String gtin) async {
    final p = _box.get(gtin);
    if (p != null) {
      await _box.put(
        gtin,
        p.copyWith(
          isDeleted: false,
          updatedAt: DateTime.now(),
          deletedAt: null,
        ),
      );
    }
  }

  @override
  Future<void> hardDelete(String gtin) async {
    await _box.delete(gtin);
  }

  @override
  Future<bool> exists(String gtin) async => _box.containsKey(gtin);
}
