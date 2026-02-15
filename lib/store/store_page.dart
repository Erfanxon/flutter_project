import 'package:flutter/material.dart';
import '../ProfilePage/profile_page.dart';
import '../cartpage/cart_page.dart';
import '../models/product.dart';
import '../recharge/recharge_page.dart';
import '../product_detail/product_detail_page.dart';

class StorePage extends StatefulWidget {
  String username;
  String password;

  StorePage({required this.username, required this.password});

  @override
  State<StorePage> createState() => _StorePageState();
}

class _StorePageState extends State<StorePage> {

  List<Product> cart = [];
  int balance = 0;

  final List<Product> products = [

    Product(
      name: "کیت پرسپولیس",
      price: 2500000,
      image: "https://images.unsplash.com/photo-1521412644187-c49fa049e84d",
      description: "کیت رسمی تیم پرسپولیس با پارچه اورجینال.",
      isBestSeller: true,
    ),

    Product(
      name: "کفش نایک ایر",
      price: 4200000,
      image: "https://images.unsplash.com/photo-1542291026-7eec264c27ff",
      description: "کفش مخصوص دویدن با تکنولوژی Air.",
      isBestSeller: true,
    ),

    Product(
      name: "توپ آدیداس",
      price: 1800000,
      image: "https://images.unsplash.com/photo-1574629810360-7efbbe195018",
      description: "توپ حرفه‌ای مسابقاتی استاندارد.",
      isBestSeller: true,
    ),

    Product(
      name: "کیت رئال مادرید",
      price: 3100000,
      image: "https://images.unsplash.com/photo-1600185365483-26d7a4cc7519",
      description: "لباس رسمی رئال مادرید فصل جدید.",
      isBestSeller: true,
    ),

    Product(
      name: "کفش پوما",
      price: 3500000,
      image: "https://images.unsplash.com/photo-1608231387042-66d1773070a5",
      description: "کفش سبک مناسب تمرین حرفه‌ای.",
      isBestSeller: true,
    ),

    Product(
      name: "لباس تمرینی ایران",
      price: 2000000,
      image: "https://images.unsplash.com/photo-1517649763962-0c623066013b",
      description: "لباس تمرینی تیم ملی ایران.",
      isBestSeller: true,
    ),

    Product(
      name: "دستکش دروازه‌بانی",
      price: 1700000,
      image: "https://images.unsplash.com/photo-1599058917765-a780eda07a3e",
      description: "دستکش حرفه‌ای مناسب مسابقات.",
      isBestSeller: true,
    ),

    Product(
      name: "ساک ورزشی نایک",
      price: 2200000,
      image: "https://images.unsplash.com/photo-1585386959984-a41552231658",
      description: "ساک جادار مخصوص باشگاه.",
      isBestSeller: true,
    ),

    // 8 محصول معمولی دیگر
    Product(
      name: "جوراب ورزشی",
      price: 450000,
      image: "https://images.unsplash.com/photo-1582582429416-6f6c33d3d3d4",
      description: "جوراب ورزشی ضد تعریق.",
    ),
    Product(
      name: "شلوار ورزشی",
      price: 1400000,
      image: "https://images.unsplash.com/photo-1520975916090-3105956dac38",
      description: "شلوار راحتی مناسب تمرین.",
    ),
    Product(
      name: "هودی ورزشی",
      price: 2600000,
      image: "https://images.unsplash.com/photo-1520975928316-56d4b07d5d76",
      description: "هودی گرم مخصوص هوای سرد.",
    ),
    Product(
      name: "کلاه ورزشی",
      price: 800000,
      image: "https://images.unsplash.com/photo-1519741497674-611481863552",
      description: "کلاه مناسب تمرین در آفتاب.",
    ),
    Product(
      name: "بطری آب حرفه‌ای",
      price: 600000,
      image: "https://images.unsplash.com/photo-1526401485004-2fda9f8b52b6",
      description: "بطری مقاوم و سبک.",
    ),
    Product(
      name: "زانو بند",
      price: 900000,
      image: "https://images.unsplash.com/photo-1594737625785-c54d6b0b8c37",
      description: "محافظ حرفه‌ای زانو.",
    ),
    Product(
      name: "مچ بند",
      price: 500000,
      image: "https://images.unsplash.com/photo-1608231387061-3f5fda5e7b7e",
      description: "مچ بند ضد حساسیت.",
    ),
    Product(
      name: "کفش فوتسال",
      price: 3300000,
      image: "https://images.unsplash.com/photo-1582582494700-5b7c8b1e6f29",
      description: "کفش مخصوص سالن با اصطکاک بالا.",
    ),
  ];

  String formatPrice(int price) {
    return price.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
          (match) => ',',
    );
  }

  @override
  Widget build(BuildContext context) {

    List<Product> bestSellers =
    products.where((p) => p.isBestSeller).toList();

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.blue[800],
        title: Text("فروشگاه ورزشی"),
        actions: [

          IconButton(
            icon: Icon(Icons.account_balance_wallet),
            onPressed: () async {
              final amount = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      RechargePage(currentBalance: balance),
                ),
              );
            },
          ),


          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          CartPage(cart: cart, balance: balance),
                    ),
                  );
                },
              ),
              if (cart.isNotEmpty)
                Positioned(
                  right: 6,
                  top: 6,
                  child: CircleAvatar(
                    radius: 8,
                    backgroundColor: Colors.red,
                    child: Text(
                      cart.length.toString(),
                      style: TextStyle(
                          fontSize: 10,
                          color: Colors.white),
                    ),
                  ),
                )
            ],
          ),

          IconButton(
            icon: Icon(Icons.person),
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProfilePage(
                    username: widget.username,
                    password: widget.password,
                  ),
                ),
              );

              if (result != null) {
                setState(() {
                  widget.username = result["username"];
                  widget.password = result["password"];
                });
              }
            },
          ),
        ],
      ),

      body: ListView(
        children: [

          Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              "محصولات پرفروش",
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
            ),
          ),

          SizedBox(
            height: 240,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: bestSellers.length,
              itemBuilder: (context, index) {
                var item = bestSellers[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductDetailPage(
                          product: item,
                          onAdd: (p) {
                            setState(() {
                              cart.add(p);
                            });
                          },
                        ),
                      ),
                    );
                  },
                  child: Container(
                    width: 200,
                    margin: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                            blurRadius: 5,
                            color: Colors.grey.shade300)
                      ],
                    ),
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius:
                          BorderRadius.vertical(
                              top:
                              Radius.circular(15)),
                          child: Image.network(
                            item.image,
                            height: 130,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Padding(
                          padding:
                          EdgeInsets.all(8),
                          child: Column(
                            children: [
                              Text(item.name,
                                  style: TextStyle(
                                      fontWeight:
                                      FontWeight.bold)),
                              SizedBox(height: 5),
                              Text(
                                  "${formatPrice(item.price)} ریال"),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              "همه محصولات",
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold),
            ),
          ),

          ...products.map((item) => GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      ProductDetailPage(
                        product: item,
                        onAdd: (p) {
                          setState(() {
                            cart.add(p);
                          });
                        },
                      ),
                ),
              );
            },
            child: Card(
              margin: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6),
              child: ListTile(
                leading: Image.network(
                  item.image,
                  width: 60,
                  fit: BoxFit.cover,
                ),
                title: Text(item.name),
                subtitle: Text(
                    "${formatPrice(item.price)} ریال"),
              ),
            ),
          )),
        ],
      ),
    );
  }
}
