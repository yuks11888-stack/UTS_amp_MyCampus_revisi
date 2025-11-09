import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  // --- Data Pribadi ---
  final String nama = "Fadli Anwar";
  final String npm = "23670162";
  final String email = "fadli28j@gmail.com";
  final String phone = "0895-XXXX-XXXX";
  final String prodi = "Informatika";
  final String semester = "5";
  // --------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Mahasiswa'),
        backgroundColor: Colors.blueAccent.shade700,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            // Bagian Header Profil
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(40.0),
              color: Colors.blueAccent.shade700,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage('Lib/assets/Avatar_student.jpg'),
                    backgroundColor: Colors.white,
                  ),
                  const SizedBox(height: 15),
                  Text(
                    nama,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "NPM: $npm",
                    style: const TextStyle(fontSize: 18, color: Colors.white70),
                  ),
                ],
              ),
            ),

            // Detail Data
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, // Align kiri
                children: [
                  // Row kecil untuk info lain (Prodi - Semester)
                  Row(
                    children: <Widget>[
                      _buildDetailCard(Icons.school, "Prodi", prodi),
                      const SizedBox(width: 15),
                      _buildDetailCard(Icons.timeline, "Semester", semester),
                    ],
                  ),
                  const SizedBox(height: 25),

                  const Text('Detail Kontak & Akun', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueAccent)),
                  const Divider(),
                  
                  // Detail Kontak
                  _buildDetailItem(
                      Icons.email_outlined, "Email", email),
                  _buildDetailItem(
                      Icons.phone_outlined, "Telepon", phone),

                  const SizedBox(height: 30),

                  // Tombol Kembali ke Dashboard
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context); 
                      },
                      icon: const Icon(Icons.dashboard),
                      label: const Text('Kembali ke Dashboard'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                        textStyle: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailItem(IconData icon, String title, String value) {
    return ListTile(
      leading: Icon(icon, color: Colors.blueAccent),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(value, style: const TextStyle(fontSize: 16)),
      contentPadding: const EdgeInsets.symmetric(vertical: 5, horizontal: 0),
    );
  }

  Widget _buildDetailCard(IconData icon, String title, String value) {
    return Expanded(
      child: Card(
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 24, color: Colors.orange),
              const SizedBox(height: 8),
              Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)),
              Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}