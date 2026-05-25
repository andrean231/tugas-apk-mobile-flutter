import 'package:flutter/material.dart';

// ═══════════════════════════════════════════
// ROOT APP
// ═══════════════════════════════════════════

class AkademikApp3 extends StatelessWidget {
  const AkademikApp3({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: SurveiPage(),
    );
  }
}

// ═══════════════════════════════════════════
// HALAMAN FORM SURVEI
// ═══════════════════════════════════════════1

class SurveiPage extends StatefulWidget {
  const SurveiPage({super.key});

  @override
  State<SurveiPage> createState() => _SurveiPageState();
}

class _SurveiPageState extends State<SurveiPage> {
  final _formKey = GlobalKey<FormState>();

  // Controller untuk input teks
  final _namaController = TextEditingController();
  final _emailController = TextEditingController();
  final _saranController = TextEditingController();

  // Nilai dropdown & radio
  String? _selectedUsia;
  int? _selectedRating;

  final List<String> _opsiUsia = ['< 17 tahun', '17–25 tahun', '26–35 tahun', '> 35 tahun'];

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _saranController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Survei Terkirim!'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Nama     : ${_namaController.text}'),
              Text('Email    : ${_emailController.text}'),
              Text('Usia     : $_selectedUsia'),
              Text('Rating   : $_selectedRating bintang'),
              Text('Saran    : ${_saranController.text}'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Tutup'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Survei Aplikasi'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ── INPUT 1: Nama ──
              const Text('Nama Lengkap',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(
                  hintText: 'Masukkan nama lengkap',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nama tidak boleh kosong';
                  }
                  if (value.length < 3) {
                    return 'Nama minimal 3 karakter';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // ── INPUT 2: Email ──
              const Text('Email',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  hintText: 'contoh@email.com',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Email tidak boleh kosong';
                  }
                  if (!value.contains('@') || !value.contains('.')) {
                    return 'Format email tidak valid';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // ── INPUT 3: Usia (Dropdown) ──
              const Text('Usia',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              DropdownButtonFormField<String>(
                value: _selectedUsia,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.cake),
                ),
                hint: const Text('Pilih rentang usia'),
                items: _opsiUsia.map((usia) {
                  return DropdownMenuItem(value: usia, child: Text(usia));
                }).toList(),
                onChanged: (value) => setState(() => _selectedUsia = value),
                validator: (value) {
                  if (value == null) return 'Usia harus dipilih';
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // ── INPUT 4: Rating (Radio Button) ──
              const Text('Rating Aplikasi',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Card(
                child: Column(
                  children: [1, 2, 3, 4, 5].map((rating) {
                    return RadioListTile<int>(
                      title: Text('$rating Bintang ${'⭐' * rating}'),
                      value: rating,
                      groupValue: _selectedRating,
                      onChanged: (value) =>
                          setState(() => _selectedRating = value),
                    );
                  }).toList(),
                ),
              ),
              if (_selectedRating == null)
                const Padding(
                  padding: EdgeInsets.only(left: 12, top: 4),
                  child: Text('Rating harus dipilih',
                      style: TextStyle(color: Colors.red, fontSize: 12)),
                ),

              const SizedBox(height: 16),

              // ── INPUT 5: Saran (Multiline) ──
              const Text('Saran & Masukan',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              TextFormField(
                controller: _saranController,
                maxLines: 4,
                decoration: const InputDecoration(
                  hintText: 'Tuliskan saran atau masukan kamu...',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Saran tidak boleh kosong';
                  }
                  if (value.length < 10) {
                    return 'Saran minimal 10 karakter';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 24),

              // ── TOMBOL SUBMIT ──
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.send),
                  label: const Text('Kirim Survei'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {
                    // cek rating manual karena Radio tidak pakai FormField
                    if (_selectedRating == null) {
                      setState(() {});
                      return;
                    }
                    _submitForm();
                  },
                ),
              ),

              const SizedBox(height: 16),

            ],
          ),
        ),
      ),
    );
  }
}