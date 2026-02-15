import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  final String username;
  final String password;

  ProfilePage({required this.username, required this.password});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {

  late TextEditingController userController;
  late TextEditingController passController;

  @override
  void initState() {
    super.initState();
    userController =
        TextEditingController(text: widget.username);
    passController =
        TextEditingController(text: widget.password);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.blue[800],
        title: Text("پروفایل"),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: userController,
              decoration:
              InputDecoration(labelText: "نام کاربری"),
            ),
            SizedBox(height: 20),
            TextField(
              controller: passController,
              decoration:
              InputDecoration(labelText: "رمز عبور"),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, {
                  "username": userController.text,
                  "password": passController.text,
                });
              },
              child: Text("ذخیره"),
            )
          ],
        ),
      ),
    );
  }
}
