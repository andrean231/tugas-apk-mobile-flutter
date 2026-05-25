import 'package:flutter/material.dart';

// ═══════════════════════════════════════════
// MODEL DATA
// ═══════════════════════════════════════════

class Dosen {
  final String nama;
  final String email;
  final String pendidikan;
  final String jabatan;
  final String mataKuliah;

  const Dosen({
    required this.nama,
    required this.email,
    required this.pendidikan,
    required this.jabatan,
    required this.mataKuliah,
  });
}
// dryedd
class MataKuliah {
  final String nama;
  final String kode;
  final int sks;
  final Dosen dosen;

  const MataKuliah({
    required this.nama,
    required this.kode,
    required this.sks,
    required this.dosen,
  });
}

// ═══════════════════════════════════════════
// ROOT APP
// ═══════════════════════════════════════════

class AkademikApp2 extends StatelessWidget {
  const AkademikApp2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Akademik App',
      initialRoute: '/',
      routes: {
        '/': (context) => const BerandaPage(),
      },
    );
  }
}

// ═══════════════════════════════════════════
// HALAMAN 1 — Beranda
// ═══════════════════════════════════════════

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  static const List<MataKuliah> daftarMK = [
    MataKuliah(
      nama: 'Pemrograman Mobile',
      kode: 'TI301',
      sks: 3,
      dosen: Dosen(
        nama: 'Dr. Andi Wijaya',
        email: 'andi.wijaya@kampus.ac.id',
        pendidikan: 'S3 Ilmu Komputer - UI',
        jabatan: 'Lektor Kepala',
        mataKuliah: 'Pemrograman Mobile',
      ),
    ),
    MataKuliah(
      nama: 'Basis Data',
      kode: 'TI201',
      sks: 3,
      dosen: Dosen(
        nama: 'Dr. Siti Rahma',
        email: 'siti.rahma@kampus.ac.id',
        pendidikan: 'S3 Sistem Informasi - ITS',
        jabatan: 'Lektor',
        mataKuliah: 'Basis Data',
      ),
    ),
    MataKuliah(
      nama: 'Jaringan Komputer',
      kode: 'TI202',
      sks: 2,
      dosen: Dosen(
        nama: 'Dr. Budi Santoso',
        email: 'budi.santoso@kampus.ac.id',
        pendidikan: 'S3 Teknik Informatika - UGM',
        jabatan: 'Asisten Profesor',
        mataKuliah: 'Jaringan Komputer',
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Beranda'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Mata Kuliah Semester Ini',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: daftarMK.length,
                itemBuilder: (context, index) {
                  final mk = daftarMK[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      leading: const Icon(Icons.book, color: Colors.blue),
                      title: Text(mk.nama),
                      subtitle: Text('${mk.kode} • ${mk.sks} SKS'),
                      trailing: const Icon(Icons.chevron_right),
                      // Navigator.push + kirim data mk
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailMataKuliahPage(mk: mk),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════
// HALAMAN 2 — Detail Mata Kuliah
// ═══════════════════════════════════════════

class DetailMataKuliahPage extends StatelessWidget {
  final MataKuliah mk;

  const DetailMataKuliahPage({super.key, required this.mk});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Mata Kuliah'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _rowDetail(Icons.book, 'Mata Kuliah', mk.nama),
                const Divider(),
                _rowDetail(Icons.tag, 'Kode', mk.kode),
                const Divider(),
                _rowDetail(Icons.star, 'SKS', '${mk.sks} SKS'),
                const Divider(),

                // Nama dosen bisa di-tap → ke ProfilDosenPage
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    children: [
                      const Icon(Icons.person, color: Colors.blue, size: 20),
                      const SizedBox(width: 10),
                      const Text('Dosen : ',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ProfilDosenPage(dosen: mk.dosen),
                            ),
                          );
                        },
                        child: Text(
                          mk.dosen.nama,
                          style: const TextStyle(
                            color: Colors.blue,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Kembali ke Beranda'),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _rowDetail(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue, size: 20),
          const SizedBox(width: 10),
          Text('$label : ',
              style: const TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════
// HALAMAN 3 — Profil Dosen
// (menerima data Dosen dari Detail)
// ═══════════════════════════════════════════

class ProfilDosenPage extends StatelessWidget {
  final Dosen dosen;

  const ProfilDosenPage({super.key, required this.dosen});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Dosen'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 48,
              backgroundColor: Colors.blue,
              child: Icon(Icons.person, size: 48, color: Colors.white),
            ),
            const SizedBox(height: 16),
            Text(
              dosen.nama,
              style: const TextStyle(
                  fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              'Dosen ${dosen.mataKuliah}',
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.email, color: Colors.blue),
                      title: const Text('Email'),
                      subtitle: Text(dosen.email),
                    ),
                    ListTile(
                      leading: const Icon(Icons.school, color: Colors.blue),
                      title: const Text('Pendidikan'),
                      subtitle: Text(dosen.pendidikan),
                    ),
                    ListTile(
                      leading: const Icon(Icons.work, color: Colors.blue),
                      title: const Text('Jabatan'),
                      subtitle: Text(dosen.jabatan),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.arrow_back),
                label: const Text('Kembali'),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}