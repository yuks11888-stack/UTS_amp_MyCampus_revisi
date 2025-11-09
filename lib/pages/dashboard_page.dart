import 'package:flutter/material.dart';
import '../widgets/menu_card.dart';
import 'profile_page.dart';
import 'placeholder_page.dart';
import 'schedule_page.dart';
import 'grades_page.dart';
import 'data_akademik_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  final String userName = "Fadli Anwar";
  
  // Daftarkan semua menu halaman dihubungkan
  List<Map<String, dynamic>> get menuItems => [
    {'title': 'Data Akademik', 'icon': Icons.list_alt, 'route': const DataAkademikPage()}, 
    {'title': 'Jadwal Kuliah', 'icon': Icons.calendar_month, 'route': const SchedulePage()}, 
    {'title': 'Nilai Mata Kuliah', 'icon': Icons.score, 'route': const GradesPage()}, 
    {'title': 'Pengaturan', 'icon': Icons.settings, 'route': const PlaceholderPage(title: 'Pengaturan')},
    {'title': 'Pusat Bantuan', 'icon': Icons.help_outline, 'route': const PlaceholderPage(title: 'Pusat Bantuan')},
    {'title': 'Tentang Aplikasi', 'icon': Icons.info_outline, 'route': const PlaceholderPage(title: 'Tentang Aplikasi')},
  ];

  void _navigateToPage(BuildContext context, Widget? page) {
    if (page != null) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => page),
      );
    } 
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('𝙈𝙮𝘾𝙖𝙢𝙥𝙪𝙨'), 
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none), 
            onPressed: () {
              _navigateToPage(context, const PlaceholderPage(title: 'Notifikasi'));
            },
          ),
        ],
      ),
      // Column utama di body ,banner di atas Row
      body: Column( 
        children: [
          // Banner Campus 
          Image.asset(
            'Lib/assets/banner_campus.jpg', // Gambar Banner
            height: 120, 
            width: double.infinity, // Selebar layar
            fit: BoxFit.cover,
          ),
          
          // Header Text Nama User
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Halo, $userName",
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
                const Icon(Icons.waving_hand, color: Colors.amber), // Icon
              ],
            ),
          ),
          
          // Konten Menu (Row Asimetris)
          Expanded( // Expanded agar sisa ruang layar diisi oleh menu
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch, // Agar card memanjang
              children: <Widget>[
                // Kolom Kiri: Card Profil Besar 
                Expanded(
                  flex: 4, 
                  child: Padding(
                    // Ubah padding top/bottom menjadi 0 karena sudah ada padding di luar Expanded
                    padding: const EdgeInsets.only(left: 20, top: 0, bottom: 20, right: 10),
                    child: MenuCard(
                      icon: Icons.person,
                      title: 'Profil',
                      isLargeProfile: true, 
                      onTap: () => _navigateToPage(context, const ProfilePage()), 
                    ),
                  ),
                ),

                // Kolom Kanan: Daftar Menu Vertikal (bisa di-scroll)
                Expanded(
                  flex: 6, 
                  child: Container(
                    color: Colors.grey.shade100, 
                    padding: const EdgeInsets.only(right: 20, top: 10, bottom: 10, left: 10),
                    child: ListView.separated(
                      itemCount: menuItems.length,
                      separatorBuilder: (context, index) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final item = menuItems[index];
                        return MenuCard(
                          icon: item['icon'] as IconData, 
                          title: item['title'] as String,
                          onTap: () => _navigateToPage(context, item['route'] as Widget?),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Footer
          Container( 
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 76, 99, 161),
              border: Border(top: BorderSide(color: Colors.grey.shade300)),
            ),
            child: const Row( 
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('© 2025 FTI UPGRIS', style: TextStyle(fontSize: 12, color: Colors.white70)),
                Text('Versi 1.0.0', style: TextStyle(fontSize: 12, color: Colors.white70)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}