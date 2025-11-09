import 'package:flutter/material.dart';

class SchedulePage extends StatelessWidget {
  const SchedulePage({super.key});

  final List<Map<String, String>> schedule = const [
    {'day': 'Senin', 'time': '10:00 - 12:30', 'course': 'Advance Mobile Programming', 'room': 'Lab 501'},
    {'day': 'Selasa', 'time': '08:00 - 10:00', 'course': 'Wireless Networking', 'room': 'R. Teori 305'},
    {'day': 'Rabu', 'time': '13:00 - 15:30', 'course': 'Sistem Basis Data', 'room': 'Lab 502'},
    {'day': 'Kamis', 'time': '08:00 - 10:00', 'course': 'Sistem Cerdas', 'room': 'R. Teori 306'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Jadwal Kuliah'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: schedule.map((item) {
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column( // Menggunakan Column
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row( // Menggunakan Row untuk hari dan jam
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(item['day']!, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueAccent)),
                        Text(item['time']!, style: const TextStyle(fontSize: 16, color: Colors.black87)),
                      ],
                    ),
                    const Divider(),
                    Text(item['course']!, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)), // Text
                    Row( // Row untuk Icon dan Ruangan
                      children: [
                        const Icon(Icons.location_on, size: 16, color: Colors.grey),
                        const SizedBox(width: 5),
                        Text(item['room']!, style: const TextStyle(fontSize: 14, color: Colors.grey)), // Text
                      ],
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}