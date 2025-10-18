import '../entities/stock.dart';
import '../repositories/stock_repository.dart';

class AddOrIncreaseStock {
  final StockRepository repo;
  AddOrIncreaseStock(this.repo);

  Future<void> call({
    required String warehouse,
    required String gtin,
    required int delta,
  }) async {
    final current = await repo.get(warehouse, gtin);
    if (current == null) {
      await repo.upsert(
        Stock(warehouse: warehouse, gtin: gtin, quantity: delta),
      );
    } else {
      current.quantity += delta;
      await repo.upsert(current);
    }
  }
}
