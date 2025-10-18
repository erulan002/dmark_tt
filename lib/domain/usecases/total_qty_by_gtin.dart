import '../repositories/stock_repository.dart';

class TotalQtyByGtin {
  final StockRepository repo;
  TotalQtyByGtin(this.repo);

  Future<int> call(String gtin) async {
    final all = await repo.list();
    return all
        .where((s) => s.gtin == gtin)
        .fold<int>(0, (sum, s) => sum + s.quantity);
  }
}
