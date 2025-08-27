import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF), // ✅ White background
      appBar: AppBar(
        title: const Text(
          "Homepage",
          style: TextStyle(color: Colors.white), // ✅ teks putih
        ),
        backgroundColor: const Color(0xFF2F4156), // ✅ Navy
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [









            // ✅ Kotak besar gambar
            Align(
              alignment: Alignment.center,
              child: Container(
                width: 1000,
                height:  200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: const Color(0xFF567C8D), // ✅ Teal background placeholder
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    
                    "https://screenesia.com/wp-content/uploads/2024/08/medium-shot-people-working-office-1-1024x683.jpg",
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
















            const SizedBox(height: 50),

            // ✅ Grid 2x2
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _GridBox(width: screenWidth * 0.4),
                    const SizedBox(width: 16),
                    _GridBox(width: screenWidth * 0.4),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _GridBox(width: screenWidth * 0.4),
                    const SizedBox(width: 16),
                    _GridBox(width: screenWidth * 0.4),
                  ],
                ),
              ],
            ),


























            const SizedBox(height: 150),

            // ✅ Ikon bawah
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                _IconWithText(Icons.home, "Home"),
                _IconWithText(Icons.info, "Detail"),
                _IconWithText(Icons.person, "Profile"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}













// Kotak grid 4
class _GridBox extends StatelessWidget {
  final double width;
  const _GridBox({super.key, required this.width});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 450,
      height: 100,
      decoration: BoxDecoration(
        color: const Color(0xFFF5EFEB), // ✅ Beige isi
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Color(0xFF567C8D), // ✅ Teal border
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2), // ✅ shadow lembut
            blurRadius: 6,
            offset: const Offset(2, 4),
          ),
        ],
      ),
    );
  }
}
















// Ikon + Tulisan bawah
class _IconWithText extends StatelessWidget {
  final IconData icon;
  final String label;
  const _IconWithText(this.icon, this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Color(0xFFC8D9E6), size: 36), // ✅ Sky Blue
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF2F4156), // ✅ Navy teks
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
  