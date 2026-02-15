import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductDetailPage extends StatelessWidget {

  final Product product;
  final Function(Product) onAdd;

  ProductDetailPage({
    required this.product,
    required this.onAdd,
  });

  String formatPrice(int price) {
    return price.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
          (match) => ',',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(product.image),
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name,
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),
                  Text("${formatPrice(product.price)} ریال"),
                  SizedBox(height: 20),
                  Text(product.description),
                  SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () {
                      onAdd(product);
                      Navigator.pop(context);
                    },
                    child: Text("افزودن به سبد خرید"),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
