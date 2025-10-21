import 'package:flutter/material.dart';

class EditProfilScreen extends StatefulWidget {
  // 🧩 Tambahkan parameter berikut
  final String namaAwal;
  final String nimAwal;

  const EditProfilScreen({
    super.key,
    required this.namaAwal,
    required this.nimAwal,
  });

  @override
  State<EditProfilScreen> createState() => _EditProfilScreenState();
}

class _EditProfilScreenState extends State<EditProfilScreen> {
  late TextEditingController namaController;
  late TextEditingController nimController;

  @override
  void initState() {
    super.initState();

    // 🧠 Isi controller dengan data dari profil
    namaController = TextEditingController(text: widget.namaAwal);
    nimController = TextEditingController(text: widget.nimAwal);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profil'),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: namaController,
              decoration: const InputDecoration(labelText: 'Nama'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: nimController,
              decoration: const InputDecoration(labelText: 'NIM'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // ✅ Kirim data baru ke halaman profil
                Navigator.pop(context, {
                  'nama': namaController.text,
                  'nim': nimController.text,
                });
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}
