import 'package:hive/hive.dart';

part 'stock.g.dart';

@HiveType(typeId: 2)
class Stock extends HiveObject {
  @HiveField(0)
  final String warehouse; // часть ключа
  @HiveField(1)
  final String gtin; // часть ключа
  @HiveField(2)
  int quantity;

  Stock({required this.warehouse, required this.gtin, required this.quantity});

  String get compositeKey => '${warehouse}::${gtin}';
}
