import 'package:flutter/material.dart';
import 'order_page.dart';

class MenuPage extends StatelessWidget {
  final List<Map<String, dynamic>> menu = [
    {"nama": "Espresso", "harga": 18000},
    {"nama": "Cappuccino", "harga": 25000},
    {"nama": "Latte", "harga": 27000},
    {"nama": "Matcha Latte", "harga": 28000},
    {"nama": "Chocolate", "harga": 26000},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
  backgroundColor: Color(0xFFFDF6F0),
  appBar: AppBar(
    title: Text("Cafe Menu"),
    backgroundColor: Color(0xFFD7BFAE),
    foregroundColor: Color(0xFF5C4B43),
    elevation: 0,
  ),
  body: ListView.builder(
    itemCount: menu.length,
    itemBuilder: (context, index) {
      return Container(
        margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 5,
          child: ListTile(
            contentPadding: EdgeInsets.all(16),
            leading: CircleAvatar(
              backgroundColor: Color(0xFFE8CFC1),
              child: Icon(Icons.local_cafe,
                  color: Color(0xFF5C4B43)),
            ),
            title: Text(
              menu[index]['nama'],
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF5C4B43),
              ),
            ),
            subtitle: Text(
              "Rp ${menu[index]['harga']}",
              style: TextStyle(color: Colors.grey[700]),
            ),
            trailing: Icon(Icons.arrow_forward_ios,
                size: 16,
                color: Color(0xFF5C4B43)),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => OrderPage(
                    nama: menu[index]['nama'],
                    harga: menu[index]['harga'],
                  ),
                ),
              );
            },
          ),
        ),
      );
    },
  ),
);
  }
  }