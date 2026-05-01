import 'package:flutter/material.dart';
import 'habit_model.dart';
import 'halaman_tambah_habit.dart';
import 'widget_kartu_habit.dart';

// StatefulWidget: data habit dapat berubah (tambah, tandai, hapus)
// sehingga tampilan harus diperbarui menggunakan setState()
class HalamanHabit extends StatefulWidget {
  const HalamanHabit({super.key});

  @override
  State<HalamanHabit> createState() => _HalamanHabitState();
}

class _HalamanHabitState extends State<HalamanHabit> {
  // Daftar habit awal sebagai contoh
  final List<Habit> _daftarHabit = [
    Habit(nama: 'Minum air'),
    Habit(nama: 'Belajar'),
    Habit(nama: 'Olahraga'),
    Habit(nama: 'Membaca buku'),
  ];

  // Method untuk menandai habit sudah dilakukan / belum
  void _tandaiHabit(int index) {
    setState(() {
      _daftarHabit[index].sudahDilakukan =
          !_daftarHabit[index].sudahDilakukan;
    });
  }

  // Method untuk menghapus habit dari daftar
  void _hapusHabit(int index) {
    final namaDihapus = _daftarHabit[index].nama;
    setState(() {
      _daftarHabit.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Habit "$namaDihapus" dihapus'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // Method untuk membuka halaman tambah habit (TAMPILAN KEDUA)
  // dan menambahkan habit baru ke daftar
  Future<void> _bukaHalamanTambah() async {
    final habitBaru = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => const HalamanTambahHabit(),
      ),
    );

    if (habitBaru != null && habitBaru.isNotEmpty) {
      setState(() {
        _daftarHabit.add(Habit(nama: habitBaru));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final jumlahSelesai =
        _daftarHabit.where((h) => h.sudahDilakukan).length;
    final jumlahTotal = _daftarHabit.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Habit Tracker'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Bagian ringkasan progress (StatelessWidget di luar)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 6, 33, 154),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color.fromARGB(255, 0, 0, 0)),
            ),
            child: Column(
              children: [
                const Text(
                  'Progress Hari Ini',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color.fromARGB(255, 255, 255, 255),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '$jumlahSelesai / $jumlahTotal habit selesai',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          // Bagian daftar habit
          Expanded(
            child: _daftarHabit.isEmpty
                ? const Center(
                    child: Text(
                      'Belum ada habit.\nTekan tombol + untuk menambahkan.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    itemCount: _daftarHabit.length,
                    itemBuilder: (context, index) {
                      // Menggunakan StatelessWidget kustom (KartuHabit)
                      return KartuHabit(
                        habit: _daftarHabit[index],
                        onTandai: () => _tandaiHabit(index),
                        onHapus: () => _hapusHabit(index),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _bukaHalamanTambah,
        backgroundColor: const Color.fromARGB(255, 122, 6, 154),

        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          'Tambah Habit',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
