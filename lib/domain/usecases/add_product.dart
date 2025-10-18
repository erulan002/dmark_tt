import '../entities/product.dart';
import '../repositories/product_repository.dart';

class AddProduct {
  final ProductRepository repo;
  AddProduct(this.repo);

  Future<void> call(Product p) async {
    if (await repo.exists(p.gtin)) {
      throw Exception('Товар с таким GTIN уже существует');
    }
    await repo.upsert(p);
  }
}
