import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final String summary;
  final String experience;

  const ProfilePage({
    super.key, 
    required this.summary, 
    required this.experience
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Foto Profil
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Container(
                  height: 180,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage('https://images.unsplash.com/photo-1504805572027-e43598739775'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  top: 120,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                   child: CircleAvatar(
  radius: 60,
  backgroundColor: Colors.blueGrey[100], // Warna cadangan jika foto gagal muncul
  backgroundImage: const AssetImage('assets/devan.jpeg'),
  // Kode di bawah ini opsional untuk mendeteksi error
  onBackgroundImageError: (exception, stackTrace) {
    print('Foto tidak ditemukan di folder assets');
  },
),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 70),

            // Nama dan Profesi
            const Text(
              "Devan Haidar Wirya Hidayat", 
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)
            ),
            const SizedBox(height: 5),
            const Text(
              "Data Scientist", 
              style: TextStyle(color: Colors.blueAccent, fontSize: 16, fontWeight: FontWeight.w500)
            ),
            
            const SizedBox(height: 20),

            // STATISTIK (Project & Followers) - Sekarang di Atas Summary
            Card(
              elevation: 0,
              color: Colors.grey[50],
              margin: const EdgeInsets.symmetric(horizontal: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
                side: BorderSide(color: Colors.grey[200]!),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildStatItem("Project", "16"),
                    Container(height: 30, width: 1, color: Colors.grey[300]),
                    _buildStatItem("Followers", "2308"),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // DATA DINAMIS (Summary & Experience) - Sekarang di Bawah Statistik
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildInfoCard("Summary", summary, Icons.description_outlined),
                  const SizedBox(height: 15),
                  _buildInfoCard("Experience", experience, Icons.work_outline),
                ],
              ),
            ),
            
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // Widget untuk Box Summary & Experience
  Widget _buildInfoCard(String title, String content, IconData icon) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: Colors.blueAccent),
              const SizedBox(width: 8),
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black54)),
            ],
          ),
          const SizedBox(height: 8),
          Text(content, style: const TextStyle(fontSize: 15, color: Colors.black87, height: 1.4)),
        ],
      ),
    );
  }

  // Widget untuk angka statistik
  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueAccent)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
      ],
    );
  }
}