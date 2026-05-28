import 'package:flutter/material.dart';

class DetailRoomPage extends StatefulWidget {
  final String roomName;
  final String imagePath;

  const DetailRoomPage({
    super.key,
    required this.roomName,
    required this.imagePath,
  });

  @override
  State<DetailRoomPage> createState() => _DetailRoomPageState();
}

class _DetailRoomPageState extends State<DetailRoomPage> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    String detail = "";
    String price = "";

    if (widget.roomName == "Suite Room") {
      detail = "Suite, 1 Kamar Tidur (duplex) Valley View";
      price = "\$100";
    } else if (widget.roomName == "Villa Room") {
      detail = "Villa Room dengan private pool dan mountain view";
      price = "\$150";
    } else if (widget.roomName == "Villa 2 Room") {
      detail = "Villa 2 Room cocok untuk keluarga dengan 2 kamar tidur";
      price = "\$200";
    } else if (widget.roomName == "Villa 3 Room") {
      detail = "Villa 3 Room mewah dengan ruang tamu luas";
      price = "\$300";
    }

    return Scaffold(
      appBar: AppBar(title: Text(widget.roomName), centerTitle: true),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            // IMAGE
            ClipRRect(
              borderRadius: BorderRadius.circular(15),

              child: Image.asset(
                widget.imagePath,
                height: 300,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

            // PRICE
            Align(
              alignment: Alignment.centerRight,

              child: Text(
                price,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // DETAIL
            Text(
              detail,
              textAlign: TextAlign.center,

              style: const TextStyle(fontSize: 18),
            ),

            const Spacer(),

            // BUTTON
            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,

                    builder: (context) {
                      return AlertDialog(
                        title: const Text("Confirm Booking"),

                        content: Text(
                          "Are you sure you want to book the ${widget.roomName} for $price per night?",
                        ),

                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },

                            child: const Text("Batal"),
                          ),

                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    "${widget.roomName} berhasil dibooking",
                                  ),
                                ),
                              );
                            },

                            child: const Text("OK"),
                          ),
                        ],
                      );
                    },
                  );
                },

                child: const Text("Book Now", style: TextStyle(fontSize: 22)),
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
}
