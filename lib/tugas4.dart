import 'package:flutter/material.dart';

// ═══════════════════════════════════════════
// ROOT APP
// ═══════════════════════════════════════════

class AkademikApp4 extends StatelessWidget {
  const AkademikApp4({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: DashboardMahasiswaPage(),
    );
  }
}

// ═══════════════════════════════════════════
// HALAMAN UTAMA — StatefulWidget (Parent)
// Semua state disimpan di sini
// ═══════════════════════════════════════════

class DashboardMahasiswaPage extends StatefulWidget {
  const DashboardMahasiswaPage({super.key});

  @override
  State<DashboardMahasiswaPage> createState() => _DashboardMahasiswaPageState();
}

class _DashboardMahasiswaPageState extends State<DashboardMahasiswaPage> {
  // ── STATE LOKAL ──
  // Disimpan di parent karena dipakai oleh beberapa widget child
  String _namaMahasiswa = 'Jonathan';   // state: nama mahasiswa
  int _jumlahTugas = 0;                 // state: jumlah tugas
  bool _isLogin = false;                // state: status login

  final _namaController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _namaController.text = _namaMahasiswa;
  }

  @override
  void dispose() {
    _namaController.dispose();
    super.dispose();
  }

  // Ubah nama → setState agar UI ikut update
  void _ubahNama() {
    setState(() {
      _namaMahasiswa = _namaController.text;
    });
  }

  // Tambah tugas → setState
  void _tambahTugas() {
    setState(() {
      _jumlahTugas++;
    });
  }

  // Kurangi tugas → setState, minimal 0
  void _kurangiTugas() {
    setState(() {
      if (_jumlahTugas > 0) _jumlahTugas--;
    });
  }

  // Toggle login/logout → setState
  void _toggleLogin() {
    setState(() {
      _isLogin = !_isLogin;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Mahasiswa'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ── INPUT NAMA ──
            const Text('Nama Mahasiswa',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _namaController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Masukkan nama',
                      prefixIcon: Icon(Icons.person),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _ubahNama,
                  child: const Text('Simpan'),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ── CHILD 1: Kartu Info Mahasiswa ──
            // Menerima data _namaMahasiswa & _isLogin dari parent
            KartuInfoMahasiswa(
              nama: _namaMahasiswa,
              isLogin: _isLogin,
            ),

            const SizedBox(height: 16),

            // ── CHILD 2: Kartu Tugas ──
            // Menerima data _jumlahTugas dari parent
            // Callback tambah/kurangi dikirim dari parent
            KartuTugas(
              jumlahTugas: _jumlahTugas,
              onTambah: _tambahTugas,
              onKurangi: _kurangiTugas,
            ),

            const SizedBox(height: 16),

            // ── TOMBOL LOGIN / LOGOUT ──
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: Icon(_isLogin ? Icons.logout : Icons.login),
                label: Text(_isLogin ? 'Logout' : 'Login'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isLogin ? Colors.red : Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: _toggleLogin,
              ),
            ),

          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════
// CHILD 1 — Kartu Info Mahasiswa
// Menerima data dari parent via constructor
// ═══════════════════════════════════════════

class KartuInfoMahasiswa extends StatelessWidget {
  final String nama;
  final bool isLogin;

  const KartuInfoMahasiswa({
    super.key,
    required this.nama,
    required this.isLogin,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Colors.blue,
                  child: Icon(Icons.person, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      nama, // data dari parent
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const Text('NIM : 2021010234',
                        style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(
                  isLogin ? Icons.check_circle : Icons.cancel,
                  color: isLogin ? Colors.green : Colors.red,
                  size: 18,
                ),
                const SizedBox(width: 6),
                Text(
                  isLogin ? 'Sedang Login' : 'Belum Login',
                  style: TextStyle(
                    color: isLogin ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════
// CHILD 2 — Kartu Tugas
// Menerima data & callback dari parent
// ═══════════════════════════════════════════

class KartuTugas extends StatelessWidget {
  final int jumlahTugas;
  final VoidCallback onTambah;
  final VoidCallback onKurangi;

  const KartuTugas({
    super.key,
    required this.jumlahTugas,
    required this.onTambah,
    required this.onKurangi,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Jumlah Tugas',
                style:
                    TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: onKurangi, // callback ke parent
                  icon: const Icon(Icons.remove_circle,
                      color: Colors.red, size: 32),
                ),
                const SizedBox(width: 16),
                Text(
                  '$jumlahTugas', // data dari parent
                  style: const TextStyle(
                      fontSize: 36, fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 16),
                IconButton(
                  onPressed: onTambah, // callback ke parent
                  icon: const Icon(Icons.add_circle,
                      color: Colors.green, size: 32),
                ),
              ],
            ),
            Center(
              child: Text(
                jumlahTugas == 0
                    ? 'Tidak ada tugas'
                    : jumlahTugas <= 3
                        ? 'Tugas masih aman 👍'
                        : 'Banyak tugas nih! 😰',
                style: TextStyle(
                  color: jumlahTugas > 3 ? Colors.red : Colors.grey,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}// fhtfh