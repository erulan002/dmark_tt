import 'package:hive_flutter/hive_flutter.dart';

import '../../domain/entities/product.dart';
import '../../domain/entities/stock.dart';

class HiveBoxes {
  static const products = 'products_box';
  static const stocks = 'stocks_box';

  static Future<void> init() async {
    await Hive.initFlutter();
    if (!Hive.isAdapterRegistered(1)) Hive.registerAdapter(ProductAdapter());
    if (!Hive.isAdapterRegistered(2)) Hive.registerAdapter(StockAdapter());
    await Future.wait([
      Hive.openBox<Product>(products),
      Hive.openBox<Stock>(stocks),
    ]);
  }

  static Box<Product> productsBox() => Hive.box<Product>(products);
  static Box<Stock> stocksBox() => Hive.box<Stock>(stocks);
}
