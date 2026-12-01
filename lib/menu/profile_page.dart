import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
        body: Column(
          children: [

            const SizedBox(height: 40),

            CircleAvatar(
              radius: 65,
              backgroundImage: NetworkImage(
                "https://i.pinimg.com/736x/b5/ce/fb/b5cefb615c19aa09b96ee81932868654.jpg",
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Jovita Theodora Atmajaya",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.circle,
                  size: 18,
                ),
                SizedBox(width: 6),
                Text(
                  "jovitatheodora",
                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            const Text(
              "0 pengikut · 1 mengikuti",
              style: TextStyle(
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Biodata",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const Text(
              "Kelas / No.Absen: 11 PPLG 1 / 16",
              style: TextStyle(
                fontSize: 16,
              ),
            ),

            const Text(
              "Deskripsi: Siswa kelas 11 PPLG 1 absen 16",
              style: TextStyle(
                fontSize: 16,
              ),
            ),
          ],
        ),
    );
  }
}
