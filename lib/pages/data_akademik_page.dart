import 'package:flutter/material.dart';

class DataAkademikPage extends StatelessWidget {
  const DataAkademikPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Akademik'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column( // Menggunakan Column
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Informasi Kuliah',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blueAccent),
            ),
            const Divider(height: 30),
            
            // Baris Data 1 (Row)
            Row( 
              children: [
                _buildInfoCard(Icons.calendar_today, 'Tahun Akademik', '2024/2025'),
                const SizedBox(width: 15),
                _buildInfoCard(Icons.format_list_numbered, 'Angkatan', '2023'),
              ],
            ),
            const SizedBox(height: 15),

            // Baris Data 2 (Row)
            Row(
              children: [
                _buildInfoCard(Icons.people_alt, 'Kelas', '5E'),
                const SizedBox(width: 15),
                _buildInfoCard(Icons.school_outlined, 'Status', 'Aktif'),
              ],
            ),
            const SizedBox(height: 30),

            // Informasi IPK (Dummy)
            Card(
              elevation: 4,
              color: Colors.lightBlue.shade50,
              child: const ListTile(
                leading: Icon(Icons.star, color: Colors.orange, size: 35),
                title: Text('Indeks Prestasi Kumulatif (IPK)', style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('Total 80 SKS | IPK Semester Lalu: 3.85'),
                trailing: Text('3.92', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.green)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(IconData icon, String title, String value) {
    return Expanded(
      child: Card(
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column( // Menggunakan Column
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 30, color: Colors.blueAccent), // Icon
              const SizedBox(height: 8),
              Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)), // Text
              Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)), // Text
            ],
          ),
        ),
      ),
    );
  }
}