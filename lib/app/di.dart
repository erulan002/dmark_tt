import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../data/repositories/product_repo_hive.dart';
import '../data/repositories/stock_repo_hive.dart';
import '../domain/repositories/product_repository.dart';
import '../domain/repositories/stock_repository.dart';

List<SingleChildWidget> providers = [
  Provider<ProductRepository>(create: (_) => ProductRepositoryHive()),
  Provider<StockRepository>(create: (_) => StockRepositoryHive()),
];
