import '../repositories/stock_repository.dart';

class DecreaseStock {
  final StockRepository repo;
  DecreaseStock(this.repo);

  Future<void> call({
    required String warehouse,
    required String gtin,
    required int delta,
  }) async {
    final current = await repo.get(warehouse, gtin);
    if (current == null) {
      throw Exception('Такого товара на складе нет');
    }
    if (delta > current.quantity) {
      throw Exception('Нельзя списать больше, чем есть на складе');
    }
    current.quantity -= delta;
    if (current.quantity == 0) {
      await repo.delete(warehouse, gtin);
    } else {
      await repo.upsert(current);
    }
  }
}
