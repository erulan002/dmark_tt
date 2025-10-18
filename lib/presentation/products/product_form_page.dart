import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../core/validators.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../../domain/usecases/add_product.dart';
import '../../domain/usecases/update_product.dart';

class ProductFormPage extends StatefulWidget {
  final Product? initial;
  const ProductFormPage({super.key, this.initial});

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _gtin = TextEditingController();
  final _price = TextEditingController();
  String? imagePath;

  @override
  void initState() {
    super.initState();
    final p = widget.initial;
    if (p != null) {
      _name.text = p.name;
      _gtin.text = p.gtin;
      _price.text = p.price.toStringAsFixed(2);
      imagePath = p.imagePath;
    }
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (file != null) setState(() => imagePath = file.path);
  }

  @override
  Widget build(BuildContext context) {
    final repo = context.read<ProductRepository>();
    final add = AddProduct(repo);
    final update = UpdateProduct(repo);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.initial == null ? 'Добавить товар' : 'Редактировать товар',
        ),
      ),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            GestureDetector(
              onTap: _pickImage,
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: imagePath == null
                    ? Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          border: Border.all(),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'Нажми, чтобы выбрать изображение (опционально)',
                        ),
                      )
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(File(imagePath!), fit: BoxFit.cover),
                      ),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'Название'),
              validator: (v) =>
                  (v == null || v.isEmpty) ? 'Введите название' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _gtin,
              decoration: const InputDecoration(labelText: 'GTIN (13 цифр)'),
              keyboardType: TextInputType.number,
              maxLength: 13,
              enabled:
                  widget.initial ==
                  null, // нельзя менять GTIN при редактировании
              validator: (v) => (v == null || !Validators.isGtin13(v))
                  ? 'Введите ровно 13 цифр'
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _price,
              decoration: const InputDecoration(labelText: 'Цена'),
              keyboardType: TextInputType.number,
              validator: (v) {
                if (v == null || v.isEmpty) return 'Введите цену';
                final parsed = double.tryParse(v.replaceAll(',', '.'));
                return parsed == null ? 'Некорректное число' : null;
              },
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              icon: const Icon(Icons.save),
              label: const Text('Сохранить'),
              onPressed: () async {
                if (!_form.currentState!.validate()) return;
                final p = Product(
                  gtin: _gtin.text,
                  name: _name.text.trim(),
                  price: double.parse(_price.text.replaceAll(',', '.')),
                  imagePath: imagePath,
                );
                try {
                  if (widget.initial == null) {
                    await add(p);
                  } else {
                    await update(p);
                  }
                  if (context.mounted) Navigator.pop(context, true);
                } catch (e) {
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        e.toString().replaceFirst('Exception: ', 'Ошибка: '),
                      ),
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
