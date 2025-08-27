import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DetailScreen(),
    );
  }
}

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF), // White
      appBar: AppBar(
        backgroundColor: const Color(0xFF2F4156), // Navy
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "Detail",
          style: TextStyle(color: Colors.white), // White
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(90.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Gambar pertama
            Container(
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Color(0xFF567C8D), width: 2), // Teal
                image: const DecorationImage(
                  image: NetworkImage(
                    "https://rupacita.com/wp-content/uploads/2020/10/washingtonian-offices.jpg",
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 15),

            
            

            // Text field untuk mengetik
            const TextField(
              decoration: InputDecoration(
                hintText: "Tulis sesuatu di sini...",
                filled: true,
                fillColor: Color(0xFFC8D9E6), // Sky Blue
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF567C8D)), // Teal
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF567C8D), width: 2, // Teal
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
