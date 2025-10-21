import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int nilai = 0;

  void menghitung() {
    // ignore: avoid_print
    print('nilai saat ini $nilai');
    setState(() {
      nilai = nilai + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Penghitung Sederhana'),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Hitung: $nilai',
              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: menghitung,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              child: const Text('Tambah Nilai'),
            ),
          ],
        ),
      ),
    );
  }
}
