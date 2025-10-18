import 'package:flutter/material.dart';

import '../../core/validators.dart';

class StockFormDialog extends StatefulWidget {
  const StockFormDialog({super.key});
  @override
  State<StockFormDialog> createState() => _StockFormDialogState();
}

class _StockFormDialogState extends State<StockFormDialog> {
  final _form = GlobalKey<FormState>();
  final wh = TextEditingController();
  final gtin = TextEditingController();
  final qty = TextEditingController(text: '1');

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Добавить/увеличить остаток'),
      content: Form(
        key: _form,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: wh,
              decoration: const InputDecoration(labelText: 'Склад'),
              validator: (v) => (v == null || v.isEmpty) ? 'Обязательно' : null,
            ),
            TextFormField(
              controller: gtin,
              decoration: const InputDecoration(labelText: 'GTIN (13 цифр)'),
              keyboardType: TextInputType.number,
              maxLength: 13,
              validator: (v) =>
                  (v == null || !Validators.isGtin13(v)) ? '13 цифр' : null,
            ),
            TextFormField(
              controller: qty,
              decoration: const InputDecoration(labelText: 'Количество'),
              keyboardType: TextInputType.number,
              validator: (v) {
                final n = int.tryParse(v ?? '');
                return (n == null || n <= 0) ? '> 0' : null;
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Отмена'),
        ),
        FilledButton(
          onPressed: () {
            if (_form.currentState!.validate()) {
              Navigator.pop(context, (
                wh: wh.text.trim(),
                gtin: gtin.text,
                qty: int.parse(qty.text),
              ));
            }
          },
          child: const Text('OK'),
        ),
      ],
    );
  }
}
