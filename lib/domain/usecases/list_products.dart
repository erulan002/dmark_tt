import '../entities/product.dart';
import '../repositories/product_repository.dart';

class ListProducts {
  final ProductRepository repo;
  ListProducts(this.repo);
  Future<List<Product>> call({
    String sortBy = 'createdAt',
    String? searchGtin,
  }) async {
    final all = await repo.list(sortBy: sortBy);
    if (searchGtin == null || searchGtin.isEmpty) return all;
    return all.where((p) => p.gtin.contains(searchGtin)).toList();
  }
}
