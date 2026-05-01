// Model data sederhana untuk merepresentasikan satu habit
class Habit {
  String nama;
  bool sudahDilakukan;

  Habit({
    required this.nama,
    this.sudahDilakukan = false,
  });
}
