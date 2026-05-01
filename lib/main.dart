import 'package:flutter/material.dart';
import 'halaman_habit.dart';

void main() {
  runApp(const HabitTrackerApp());
}

// StatelessWidget: konfigurasi aplikasi tidak berubah saat runtime
class HabitTrackerApp extends StatelessWidget {
  const HabitTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Habit Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 122, 6, 154)),
        scaffoldBackgroundColor: const Color(0xFFF7F5FF),
        appBarTheme: const AppBarTheme(
          backgroundColor: const Color.fromARGB(255, 122, 6, 154),
          foregroundColor: Colors.white,
          elevation: 2,
        ),
      ),
      home: const HalamanHabit(),
    );
  }
}
