import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AddProductPage extends StatelessWidget {
  AddProductPage({super.key});

  final title = TextEditingController();
  final price = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Product')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: title,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            TextField(
              controller: price,
              decoration: const InputDecoration(labelText: 'Price'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await ApiService.addProduct({
                  "title": title.text,
                  "price": int.parse(price.text),
                  "image": "https://via.placeholder.com/150",
                  "star": 5,
                  "quantity": 1
                });
                Navigator.pop(context);
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }
}