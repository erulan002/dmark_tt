import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../domain/entities/stock.dart';
import '../../domain/repositories/stock_repository.dart';
import '../../domain/usecases/add_or_increase_stock.dart';
import '../../domain/usecases/decrease_stock.dart';
import '../../domain/usecases/list_stocks.dart';
import 'stock_form_dialog.dart';

class StocksPage extends StatefulWidget {
  const StocksPage({super.key});
  @override
  State<StocksPage> createState() => _StocksPageState();
}

class _StocksPageState extends State<StocksPage> {
  String? filterWarehouse;

  Future<int> _totalQty(BuildContext context) async {
    final repo = context.read<StockRepository>();
    final all = await ListStocks(repo)();
    return all.fold<int>(0, (sum, s) => sum + s.quantity);
  }

  @override
  Widget build(BuildContext context) {
    final repo = context.read<StockRepository>();
    final listUsecase = ListStocks(repo);
    final addUsecase = AddOrIncreaseStock(repo);
    final decUsecase = DecreaseStock(repo);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Остатки'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () async {
              final v = await showDialog<String?>(
                context: context,
                builder: (_) => const _WarehouseFilterDialog(),
              );
              setState(() => filterWarehouse = v);
            },
          ),
          FutureBuilder<int>(
            future: _totalQty(context),
            builder: (_, snap) => Center(
              child: Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Text('Итого: ${snap.data ?? 0}'),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final res = await showDialog<({String wh, String gtin, int qty})>(
            context: context,
            builder: (_) => const StockFormDialog(),
          );
          if (res != null)
            await addUsecase(warehouse: res.wh, gtin: res.gtin, delta: res.qty);
          setState(() {});
        },
        child: const Icon(Icons.add),
      ),
      body: FutureBuilder<List<Stock>>(
        future: listUsecase(warehouse: filterWarehouse),
        builder: (_, snap) {
          if (!snap.hasData)
            return const Center(child: CircularProgressIndicator());
          final items = snap.data!;
          if (items.isEmpty) return const Center(child: Text('Нет записей'));
          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (_, i) {
              final s = items[i];
              return Card(
                child: ListTile(
                  title: Text('Склад: ${s.warehouse}'),
                  subtitle: Text('GTIN: ${s.gtin}\nКол-во: ${s.quantity}'),
                  isThreeLine: true,
                  trailing: IconButton(
                    icon: const Icon(Icons.remove),
                    onPressed: () async {
                      // уменьшение (с валидацией)
                      final controller = TextEditingController(text: '1');
                      final ok = await showDialog<bool>(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: const Text('Списать количество'),
                          content: TextField(
                            controller: controller,
                            keyboardType: TextInputType.number,
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: const Text('Отмена'),
                            ),
                            FilledButton(
                              onPressed: () => Navigator.pop(context, true),
                              child: const Text('OK'),
                            ),
                          ],
                        ),
                      );
                      if (ok == true) {
                        final delta = int.tryParse(controller.text) ?? 0;
                        if (delta > 0) {
                          try {
                            await decUsecase(
                              warehouse: s.warehouse,
                              gtin: s.gtin,
                              delta: delta,
                            );
                            setState(() {});
                          } catch (e) {
                            if (!context.mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  e.toString().replaceFirst(
                                    'Exception: ',
                                    'Ошибка: ',
                                  ),
                                ),
                              ),
                            );
                          }
                        }
                      }
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _WarehouseFilterDialog extends StatefulWidget {
  const _WarehouseFilterDialog();

  @override
  State<_WarehouseFilterDialog> createState() => _WarehouseFilterDialogState();
}

class _WarehouseFilterDialogState extends State<_WarehouseFilterDialog> {
  final ctrl = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Фильтр по складу'),
      content: TextField(
        controller: ctrl,
        decoration: const InputDecoration(
          hintText: 'Оставь пустым, чтобы сбросить',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, null),
          child: const Text('Сброс'),
        ),
        FilledButton(
          onPressed: () =>
              Navigator.pop(context, ctrl.text.isEmpty ? null : ctrl.text),
          child: const Text('Применить'),
        ),
      ],
    );
  }
}
