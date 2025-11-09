import 'package:flutter/material.dart';

class GradesPage extends StatelessWidget {
  const GradesPage({super.key});

  // Data Nilai Matakuliah Informatika
  final List<Map<String, dynamic>> grades = const [
    {'code': 'INF501', 'name': 'Advance Mobile Programming', 'sks': 3, 'grade': 'A'},
    {'code': 'INF502', 'name': 'Wireless Networking', 'sks': 3, 'grade': 'A'},
    {'code': 'INF503', 'name': 'Sistem Basis Data', 'sks': 3, 'grade': 'B+'},
    {'code': 'INF504', 'name': 'Sistem Cerdas', 'sks': 2, 'grade': 'B'},
    {'code': 'INF505', 'name': 'E-Commerce', 'sks': 3, 'grade': 'C+'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nilai Mata Kuliah'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Transkrip Nilai Semester 5',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blueAccent),
            ),
            const Divider(height: 30),
            
            // Menggunakan ListView.builder di dalam Column
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: grades.length,
              itemBuilder: (context, index) {
                final item = grades[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  elevation: 2,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: item['grade'] == 'A' ? Colors.green : Colors.orange,
                      child: Text(item['grade'] as String, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                    title: Text(item['name'] as String, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text('${item['code']} | ${item['sks']} SKS'),
                    trailing: const Icon(Icons.check_circle_outline, color: Colors.blue),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),

            // Text untuk ringkasan
            const Text(
              'Catatan: Nilai ini bersifat sementara dan dapat berubah setelah validasi Dosen.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}