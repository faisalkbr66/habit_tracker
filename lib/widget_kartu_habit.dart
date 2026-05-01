import 'package:flutter/material.dart';
import 'habit_model.dart';

// StatelessWidget: kartu ini hanya MENAMPILKAN data habit yang diberikan
// dari parent. Tampilan tidak menyimpan state sendiri - perubahan
// dipicu oleh parent yang memanggil setState() saat data berubah.
class KartuHabit extends StatelessWidget {
  final Habit habit;
  final VoidCallback onTandai;
  final VoidCallback onHapus;

  const KartuHabit({
    super.key,
    required this.habit,
    required this.onTandai,
    required this.onHapus,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: Checkbox(
          value: habit.sudahDilakukan,
          activeColor:const Color.fromARGB(255, 122, 6, 154),

          onChanged: (_) => onTandai(),
        ),
        title: Text(
          habit.nama,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            decoration: habit.sudahDilakukan
                ? TextDecoration.lineThrough
                : TextDecoration.none,
            color:
                habit.sudahDilakukan ? const Color.fromARGB(255, 100, 100, 100) : Colors.black87,
          ),
        ),
        subtitle: Text(
          habit.sudahDilakukan ? 'Sudah dilakukan' : 'Belum dilakukan',
          style: TextStyle(
            color: habit.sudahDilakukan
                ? Colors.green
                : const Color.fromARGB(255, 39, 25, 165),
            fontSize: 13,
          ),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.redAccent),
          onPressed: onHapus,
          tooltip: 'Hapus habit',
        ),
      ),
    );
  }
}
