import 'package:flutter/material.dart';
import 'editprofil_screen.dart';

class ProfilScreen extends StatefulWidget {
  const ProfilScreen({super.key});

  @override
  State<ProfilScreen> createState() => _ProfilScreenState();
}

class _ProfilScreenState extends State<ProfilScreen> {
  // 🧍‍♂️ Data profil disimpan di variabel
  String nama = 'Bettanuary Danu Mahendra Putra';
  String nim = '230119007';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Saya'),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.teal,
              child: Icon(Icons.person, size: 60, color: Colors.white),
            ),
            const SizedBox(height: 20),
            Text(
              nama,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text('NIM: $nim'),
            const SizedBox(height: 30),

            // Tombol Edit Profil
            ElevatedButton(
              onPressed: () async {
                // 👇 Buka halaman edit dan tunggu hasilnya
                final hasil = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => EditProfilScreen(
                      namaAwal: nama,
                      nimAwal: nim,
                    ),
                  ),
                );

                // Jika user menyimpan data baru
                if (hasil != null && hasil is Map<String, String>) {
                  setState(() {
                    nama = hasil['nama']!;
                    nim = hasil['nim']!;
                  });
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              child: const Text('Edit Profil'),
            ),
          ],
        ),
      ),
    );
  }
}
