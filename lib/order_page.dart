import 'package:flutter/material.dart';

class OrderPage extends StatefulWidget {
  final String nama;
  final int harga;

  OrderPage({required this.nama, required this.harga});

  @override
  _OrderPageState createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  int jumlah = 1;

  @override
  Widget build(BuildContext context) {
    int total = jumlah * widget.harga;

    return Scaffold(
  backgroundColor: Color(0xFFFDF6F0),
  appBar: AppBar(
    title: Text("Order"),
    backgroundColor: Color(0xFFD7BFAE),
    foregroundColor: Color(0xFF5C4B43),
    elevation: 0,
  ),
  body: Padding(
    padding: EdgeInsets.all(24),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(Icons.local_cafe,
            size: 100,
            color: Color(0xFFD7BFAE)),
        SizedBox(height: 20),
        Text(widget.nama,
            style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF5C4B43))),
        SizedBox(height: 10),
        Text("Rp ${widget.harga}",
            style: TextStyle(
                fontSize: 18,
                color: Colors.grey[700])),
        SizedBox(height: 30),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: Icon(Icons.remove_circle_outline),
              onPressed: () {
                if (jumlah > 1) {
                  setState(() {
                    jumlah--;
                  });
                }
              },
            ),
            Text("$jumlah",
                style: TextStyle(fontSize: 18)),
            IconButton(
              icon: Icon(Icons.add_circle_outline),
              onPressed: () {
                setState(() {
                  jumlah++;
                });
              },
            ),
          ],
        ),

        SizedBox(height: 20),
        Text("Total: Rp ${jumlah * widget.harga}",
            style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF5C4B43))),
        SizedBox(height: 30),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFFD7BFAE),
              padding: EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Pesanan berhasil dibuat"),
                ),
              );
            },
            child: Text("Pesan Sekarang",
                style: TextStyle(
                    color: Color(0xFF5C4B43),
                    fontWeight: FontWeight.bold)),
          ),
        )
      ],
    ),
  ),
);
    }}