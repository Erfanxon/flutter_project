import 'package:flutter/material.dart';

class RechargePage extends StatefulWidget {

  final int currentBalance;

  RechargePage({required this.currentBalance});

  @override
  State<RechargePage> createState() => _RechargePageState();
}

class _RechargePageState extends State<RechargePage> {

  TextEditingController amountController =
  TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("شارژ حساب")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text("موجودی فعلی: ${widget.currentBalance} ریال"),
            SizedBox(height: 20),
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration:
              InputDecoration(labelText: "مبلغ شارژ"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                int amount =
                    int.tryParse(amountController.text) ?? 0;
                Navigator.pop(context, amount);
              },
              child: Text("افزایش موجودی"),
            )
          ],
        ),
      ),
    );
  }
}
