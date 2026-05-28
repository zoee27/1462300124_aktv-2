import 'package:flutter/material.dart';
import 'travelgo_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            const Text(
              "Welcome to",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 5),

            const Text("PRAKTIKUM PAB 2026", style: TextStyle(fontSize: 20)),

            const SizedBox(height: 50),

            const Text(
              "1462300124",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 40),

            Image.asset('assets/images/images.jpg', height: 220),

            const SizedBox(height: 30),

            const Text(
              "Natasya Exelia Putri Ramadhani",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 80),

            SizedBox(
              width: 220,
              height: 60,

              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const TravelGoPage(),
                    ),
                  );
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff98e6ab),
                ),

                child: const Text(
                  "Masuk",
                  style: TextStyle(fontSize: 28, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
