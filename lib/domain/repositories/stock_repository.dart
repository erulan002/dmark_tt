import '../entities/stock.dart';

abstract class StockRepository {
  Future<void> upsert(Stock stock);
  Future<Stock?> get(String warehouse, String gtin);
  Future<List<Stock>> list({String? warehouse});
  Future<void> delete(String warehouse, String gtin);
}
