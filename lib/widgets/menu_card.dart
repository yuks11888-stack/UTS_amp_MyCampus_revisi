import 'package:flutter/material.dart';

class MenuCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool isLargeProfile; // Flag untuk membedakan card Profil besar

  const MenuCard({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.isLargeProfile = false, // Default ke false
  });

  @override
  Widget build(BuildContext context) {
    
    // Bagian 1: Card Profil Besar (Halaman Dashboard - Kiri)
    
    if (isLargeProfile) {
      return InkWell( // Menggunakan InkWell agar area Card bisa diklik
        onTap: onTap,
        child: Container(
          height: double.infinity, // Ambil tinggi maksimal
          padding: const EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            color: Colors.blueAccent.shade700,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column( // Menggunakan Column
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Foto/Avatar Profil
              const CircleAvatar( 
                radius: 40,
                backgroundImage: AssetImage('Lib/assets/Avatar_student.jpg'), 
                backgroundColor: Colors.white,
              ),
              const SizedBox(height: 15),
              // Text Nama Anda
              const Text( 
                "Halo, Fadli Anwar", 
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                "Akses detail profil & data pribadi Anda.",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon( // Tombol (Icon + Text)
                onPressed: onTap,
                icon: const Icon(Icons.arrow_forward_ios, size: 16),
                label: const Text('Ke Profil'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.blueAccent.shade700,
                ),
              ),
            ],
          ),
        ),
      );
    }
    
    
    // Card Menu Vertikal (Halaman Dashboard - Kanan)

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 15.0),
          child: Row( // Menggunakan Row untuk tata letak horizontal (Icon - Text)
            children: <Widget>[
              Icon(icon, size: 30, color: Colors.blue.shade600), // Icon
              const SizedBox(width: 15),
              Text( // Text
                title, 
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              const Spacer(),
              const Icon(Icons.chevron_right, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}