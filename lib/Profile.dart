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
      home: ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 🎨 Warna dari palet
    const navy = Color(0xFF2F4156);
    const teal = Color(0xFF567C8D);
    const skyBlue = Color(0xFFC8D9E6);
    const beige = Color(0xFFF5EFEB);
    const white = Color(0xFFFFFFFF);










    return Scaffold(
      backgroundColor: beige, // background utama Beige
      appBar: AppBar(
        title: const Text("Profile"),
        centerTitle: true,
        backgroundColor: navy, // AppBar Navy
        foregroundColor: white, // Teks AppBar putih
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [







            
            // HEADER BOX
            Center(
              child: Container(
                width: MediaQuery.of(context).size.width * 0.85, // ⬅️ lebih kecil
                margin: const EdgeInsets.symmetric(vertical: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: teal, width: 1),
                  boxShadow: [
                    BoxShadow(
                      color: navy.withOpacity(0.1),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    )
                  ],
                ),


                child: Column(
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundImage: const NetworkImage(
                            "https://cnc-magazine.oramiland.com/parenting/images/foto-formal.width-800.format-webp.webp",
                          ),
                          backgroundColor: skyBlue,
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text("Rachel Vennya",
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: navy)),
                            Text("Hello everyone, my name is farida azzahra, and I’m really excited to introduce myself to you today.  ",
                                style: TextStyle(color: Colors.black54)),
                          ],
                        )
                      ],
                    ),

















                    const SizedBox(height: 16),
                    // 3 ikon bulat
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        CircleAvatar(
                            radius: 18,
                            backgroundColor: navy,
                            child: const Icon(Icons.star, color: white)),
                        CircleAvatar(
                            radius: 18,
                            backgroundColor: navy,
                            child: const Icon(Icons.favorite, color: white)),
                        CircleAvatar(
                            radius: 18,
                            backgroundColor: navy,
                            child: const Icon(Icons.settings, color: white)),
                      ],
                    )
                  ],
                ),
              ),
            ),












            const SizedBox(height: 24),
            // PENGATURAN PROFIL
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 76.0),
              child: Text(
                "Pengaturan Profil",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: navy),
              ),
            ),













            const SizedBox(height: 16),

            // Daftar menu pengaturan
            ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: const [
                SettingCard(
                    icon: Icons.lock,
                    judul: "Keamanan",
                    sub: "Atur password & privasi"),
                SettingCard(
                    icon: Icons.notifications,
                    judul: "Notifikasi",
                    sub: "Kelola notifikasi aplikasi"),
                SettingCard(
                    icon: Icons.color_lens,
                    judul: "Tampilan",
                    sub: "Ubah tema & warna aplikasi"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}












// Widget Kartu Pengaturan
class SettingCard extends StatelessWidget {
  final IconData icon;
  final String judul;
  final String sub;

  const SettingCard({
    super.key,
    required this.icon,
    required this.judul,
    required this.sub,
  });

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF2F4156);
    const teal = Color(0xFF567C8D);
    const skyBlue = Color(0xFFC8D9E6);
    const white = Color(0xFFFFFFFF);

    return Center(
      child: Container(
        width: MediaQuery.of(context).size.width * 0.85, // ⬅️ kotak lebih kecil
        margin: const EdgeInsets.symmetric(vertical: 6),
        child: Card(
          color: white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: const BorderSide(color: teal, width: 1),
          ),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: skyBlue,
              child: Icon(icon, color: navy),
            ),
            title: Text(judul,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: navy)),
            subtitle: Text(sub),
            trailing: const Icon(Icons.chevron_right, color: teal),
          ),
        ),
      ),
    );
  }
}
