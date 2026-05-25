//chftfh
import 'package:flutter/material.dart';

void main() {
  runApp(const AkademikApp());
}

class AkademikApp extends StatelessWidget {
  const AkademikApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: DashboardPage(),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // 1. AppBar — header halaman
      appBar: AppBar(
        title: const Text('Dashboard Akademik'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 2. Card — kartu informasi mahasiswa
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Nama   : Jonathan',
                        style: TextStyle(fontSize: 16)),
                    SizedBox(height: 6),
                    Text('NIM    : 2021010234',
                        style: TextStyle(fontSize: 16)),
                    SizedBox(height: 6),
                    Text('Prodi  : Teknik Informatika',
                        style: TextStyle(fontSize: 16)),
                    SizedBox(height: 6),
                    Text('IPK    : 3.75',
                        style: TextStyle(fontSize: 16,
                            fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),
            const Text('Menu', style: TextStyle(fontSize: 16,
                fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            // 3. Row — satu baris menu
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _itemMenu(Icons.schedule, 'Jadwal'),
                _itemMenu(Icons.assignment, 'Tugas'),
                _itemMenu(Icons.book, 'Nilai'),
                _itemMenu(Icons.person, 'Profil'),
              ],
            ),

            const SizedBox(height: 32),

            // 4. ElevatedButton — tombol aksi
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text('Lihat KRS'),
              ),
            ),

          ],
        ),
      ),
    );
  }

  Widget _itemMenu(IconData ikon, String label) {
    return Column(
      children: [
        Icon(ikon, size: 32, color: Colors.blue),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}