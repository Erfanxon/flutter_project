import 'package:flutter/material.dart';
import '../models/product.dart';

class CartPage extends StatefulWidget {
  List<Product> cart;
  int balance;

  CartPage({
    required this.cart,
    required this.balance,
  });

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {

  late Map<Product, int> cartItems;

  @override
  void initState() {
    super.initState();

    cartItems = {};

    for (var item in widget.cart) {
      if (cartItems.containsKey(item)) {
        cartItems[item] = cartItems[item]! + 1;
      } else {
        cartItems[item] = 1;
      }
    }
  }

  String formatPrice(int price) {
    return price.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
          (match) => ',',
    );
  }

  int getTotal() {
    int total = 0;
    cartItems.forEach((product, quantity) {
      total += product.price * quantity;
    });
    return total;
  }

  @override
  Widget build(BuildContext context) {

    int total = getTotal();

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.blue[800],
        title: Text("سبد خرید"),
      ),

      body: Column(
        children: [

          // 🔹 نمایش موجودی
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16),
            color: Colors.white,
            child: Text(
              "موجودی شما: ${formatPrice(widget.balance)} ریال",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),

          Expanded(
            child: cartItems.isEmpty
                ? Center(
              child: Text(
                "سبد خرید شما خالی است",
                style: TextStyle(fontSize: 16),
              ),
            )
                : ListView(
              children: cartItems.entries.map((entry) {
                var product = entry.key;
                int quantity = entry.value;

                return Card(
                  margin: EdgeInsets.all(8),
                  child: ListTile(
                    leading: Image.network(
                      product.image,
                      width: 50,
                      fit: BoxFit.cover,
                    ),
                    title: Text(product.name),
                    subtitle: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Text(
                            "${formatPrice(product.price)} ریال"),
                        Text("تعداد: $quantity"),
                      ],
                    ),
                    trailing: IconButton(
                      icon: Icon(Icons.delete,
                          color: Colors.red),
                      onPressed: () {
                        setState(() {
                          cartItems.remove(product);
                        });
                      },
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          // 🔹 بخش پرداخت
          if (cartItems.isNotEmpty)
            Container(
              padding: EdgeInsets.all(16),
              color: Colors.white,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "قیمت نهایی:",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16),
                      ),
                      Text(
                        "${formatPrice(total)} ریال",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                        Colors.blue[800],
                        padding:
                        EdgeInsets.symmetric(
                            vertical: 14),
                      ),
                      onPressed: () {

                        if (widget.balance >= total) {

                          setState(() {
                            widget.balance -= total;
                            cartItems.clear();
                          });

                          ScaffoldMessenger.of(context)
                              .showSnackBar(
                            SnackBar(
                              content: Text(
                                  "خرید با موفقیت انجام شد"),
                            ),
                          );

                        } else {

                          ScaffoldMessenger.of(context)
                              .showSnackBar(
                            SnackBar(
                              content:
                              Text("موجودی کافی نیست"),
                            ),
                          );

                        }
                      },
                      child: Text(
                        "پرداخت",
                        style: TextStyle(
                            fontSize: 16),
                      ),
                    ),
                  )
                ],
              ),
            ),
        ],
      ),
    );
  }
}
