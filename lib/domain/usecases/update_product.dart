import '../entities/product.dart';
import '../repositories/product_repository.dart';

class UpdateProduct {
  final ProductRepository repo;
  UpdateProduct(this.repo);

  Future<void> call(Product p) =>
      repo.upsert(p.copyWith(updatedAt: DateTime.now()));
}
