import 'package:flutter/material.dart';

// StatefulWidget: nilai input pada TextField berubah-ubah
// sehingga butuh state untuk validasi dan menampung input pengguna
class HalamanTambahHabit extends StatefulWidget {
  const HalamanTambahHabit({super.key});

  @override
  State<HalamanTambahHabit> createState() => _HalamanTambahHabitState();
}

class _HalamanTambahHabitState extends State<HalamanTambahHabit> {
  final TextEditingController _controller = TextEditingController();
  String _pesanError = '';

  // Method untuk memvalidasi dan menyimpan habit baru
  void _simpanHabit() {
    final nama = _controller.text.trim();

    if (nama.isEmpty) {
      setState(() {
        _pesanError = 'Nama habit tidak boleh kosong';
      });
      return;
    }

    if (nama.length < 3) {
      setState(() {
        _pesanError = 'Nama habit minimal 3 karakter';
      });
      return;
    }

    // Mengirim data kembali ke halaman utama
    Navigator.pop(context, nama);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Habit Baru'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Nama Habit',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _controller,
              autofocus: true,
              decoration: InputDecoration(
                hintText: 'Contoh: Belajar Flutter',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                prefixIcon: const Icon(Icons.edit),
                errorText: _pesanError.isEmpty ? null : _pesanError,
              ),
              onChanged: (_) {
                // Reset pesan error ketika pengguna mengetik
                if (_pesanError.isNotEmpty) {
                  setState(() {
                    _pesanError = '';
                  });
                }
              },
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _simpanHabit,
                icon: const Icon(Icons.check),
                label: const Text(
                  'Simpan Habit',
                  style: TextStyle(fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 122, 6, 154),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
                label: const Text(
                  'Batal',
                  style: TextStyle(fontSize: 16),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor:const Color.fromARGB(255, 122, 6, 154),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
