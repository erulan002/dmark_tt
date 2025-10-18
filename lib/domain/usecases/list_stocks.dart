import '../entities/stock.dart';
import '../repositories/stock_repository.dart';

class ListStocks {
  final StockRepository repo;
  ListStocks(this.repo);
  Future<List<Stock>> call({String? warehouse}) =>
      repo.list(warehouse: warehouse);
}
