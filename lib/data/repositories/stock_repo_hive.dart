import 'package:hive/hive.dart';

import '../../domain/entities/stock.dart';
import '../../domain/repositories/stock_repository.dart';
import '../datasources/hive_boxes.dart';

class StockRepositoryHive implements StockRepository {
  final Box<Stock> _box = HiveBoxes.stocksBox();

  String _key(String w, String g) => '$w::$g';

  @override
  Future<void> upsert(Stock stock) async {
    await _box.put(stock.compositeKey, stock);
  }

  @override
  Future<Stock?> get(String warehouse, String gtin) async =>
      _box.get(_key(warehouse, gtin));

  @override
  Future<List<Stock>> list({String? warehouse}) async {
    final v = _box.values;
    return warehouse == null
        ? v.toList()
        : v.where((s) => s.warehouse == warehouse).toList();
  }

  @override
  Future<void> delete(String warehouse, String gtin) async {
    await _box.delete(_key(warehouse, gtin));
  }
}
