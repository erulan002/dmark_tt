import 'package:hive/hive.dart';

part 'product.g.dart';

@HiveType(typeId: 1)
class Product extends HiveObject {
  @HiveField(0)
  final String gtin;
  @HiveField(1)
  String name;
  @HiveField(2)
  double price;
  @HiveField(3)
  bool isDeleted;
  @HiveField(4)
  String? imagePath;
  @HiveField(5)
  DateTime createdAt;
  @HiveField(6)
  DateTime? updatedAt;
  @HiveField(7)
  DateTime? deletedAt;

  Product({
    required this.gtin,
    required this.name,
    required this.price,
    this.isDeleted = false,
    this.imagePath,
    DateTime? createdAt,
    this.updatedAt,
    this.deletedAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Product copyWith({
    String? name,
    double? price,
    bool? isDeleted,
    String? imagePath,
    DateTime? updatedAt,
    DateTime? deletedAt,
  }) => Product(
    gtin: gtin,
    name: name ?? this.name,
    price: price ?? this.price,
    isDeleted: isDeleted ?? this.isDeleted,
    imagePath: imagePath ?? this.imagePath,
    createdAt: createdAt,
    updatedAt: updatedAt ?? DateTime.now(),
    deletedAt: deletedAt ?? this.deletedAt,
  );
}
