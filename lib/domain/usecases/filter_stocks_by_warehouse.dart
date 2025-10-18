import '../entities/stock.dart';
import '../repositories/stock_repository.dart';

class FilterStocksByWarehouse {
  final StockRepository repo;
  FilterStocksByWarehouse(this.repo);
  Future<List<Stock>> call(String warehouse) => repo.list(warehouse: warehouse);
}