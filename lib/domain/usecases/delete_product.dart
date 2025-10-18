import '../repositories/product_repository.dart';

class DeleteProduct {
  final ProductRepository repo;
  DeleteProduct(this.repo);
  Future<void> call(String gtin) => repo.softDelete(gtin);
}
