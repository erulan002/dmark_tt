import '../entities/product.dart';

abstract class ProductRepository {
  Future<void> upsert(Product product);
  Future<Product?> getByGtin(String gtin);
  Future<List<Product>> list({String? sortBy}); // 'createdAt' | 'name'
  Future<void> softDelete(String gtin);
  Future<void> restore(String gtin); // по желанию
  Future<void> hardDelete(String gtin); // по желанию
  Future<bool> exists(String gtin);
}
