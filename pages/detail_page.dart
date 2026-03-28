import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final Map product;

  const DetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product['title'])),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(product['image']),
          const SizedBox(height: 10),
          Text('Price: \$${product['price']}'),
          Text('Star: ${product['star']}'),
          Text('Quantity: ${product['quantity']}'),
        ],
      ),
    );
  }
}