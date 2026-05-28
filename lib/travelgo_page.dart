import 'package:flutter/material.dart';
import 'detail_room_page.dart';

class TravelGoPage extends StatefulWidget {
  const TravelGoPage({super.key});

  @override
  State<TravelGoPage> createState() => _TravelGoPageState();
}

class _TravelGoPageState extends State<TravelGoPage> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("TravelGo"), centerTitle: true),

      body: Padding(
        padding: const EdgeInsets.all(15),

        child: Column(
          children: [
            // BANNER
            ClipRRect(
              borderRadius: BorderRadius.circular(15),

              child: Image.asset(
                'assets/images/travel.jpg',
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

            // ROOM LIST
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,

                children: [
                  roomCard(context, "Suite Room", "assets/images/room1.jpg"),

                  roomCard(context, "Villa Room", "assets/images/room2.jpg"),

                  roomCard(context, "Villa 2 Room", "assets/images/room3.jpg"),

                  roomCard(context, "Villa 3 Room", "assets/images/room4.jpg"),
                ],
              ),
            ),
          ],
        ),
      ),

      // BOTTOM NAVIGATION BAR
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,

        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });

          if (index == 0) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text("Home Selected")));
          } else if (index == 1) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text("Booking Selected")));
          } else if (index == 2) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text("Profile Selected")));
          }
        },

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),

          BottomNavigationBarItem(
            icon: Icon(Icons.book_online),
            label: "Booking",
          ),

          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  Widget roomCard(BuildContext context, String title, String image) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                DetailRoomPage(roomName: title, imagePath: image),
          ),
        );
      },

      child: Card(
        elevation: 5,

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),

        child: Padding(
          padding: const EdgeInsets.all(10),

          child: Column(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),

                  child: Image.asset(
                    image,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),

              const Text("\$100"),
            ],
          ),
        ),
      ),
    );
  }
}
