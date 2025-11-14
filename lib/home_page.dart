import 'package:flutter/material.dart';
import 'donate_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF48D1C2),
      body: SafeArea(
        child: Column(
          children: [
            // ===== HEADER =====
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Icon(Icons.arrow_back, color: Colors.white, size: 25),
                  Text(
                    "SEARCH FILTER",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Icon(Icons.menu, color: Colors.white, size: 25),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // ===== TAB =====
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                const Text("Option 1", style: TextStyle(color: Colors.white70)),
                Column(
                  children: [
                    const Text(
                      "Option 2",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ],
                ),
                const Text("Option 3", style: TextStyle(color: Colors.white70)),
              ],
            ),

            const SizedBox(height: 20),

            // ===== CONTENT =====
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Color.fromARGB(230, 200, 200, 200),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: ListView(
                  children: [
                    cardItem(context, "Help Lorem ipsum 01"),
                    cardItem(context, "Help Lorem ipsum 02"),
                    cardItem(context, "Help Lorem ipsum 03"),
                    cardItem(context, "Help Lorem ipsum 04"),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== CARD ITEM =====
  Widget cardItem(BuildContext context, String title) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DonatePage(
              title: title,
              description:
                  'Lorem ipsum dolor sit amet, adipiscing elit, sed diam nonummy nibh euismod',
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Color.fromARGB(255, 255, 255, 255),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            // CAMERA ICON BOX
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: const Color(0xFF48D1C2),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Center(
                child: Icon(Icons.photo_camera, color: Colors.white, size: 35),
              ),
            ),

            const SizedBox(width: 15),

            // TEXT AREA
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    "Lorem ipsum dolor sit amet, sed diam nonummy nibh euismod",
                    style: TextStyle(fontSize: 12, color: Colors.black54),
                  ),

                  const SizedBox(height: 10),

                  // SLIDER ROW + DOLLAR ICON
                  Row(
                    children: [
                      const Icon(Icons.attach_money,
                          size: 20, color: Colors.teal),
                      const SizedBox(width: 10),
                      Expanded(
                        child: SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            thumbColor: const Color(0xFF48D1C2),
                            activeTrackColor: const Color(0xFF48D1C2),
                            inactiveTrackColor: const Color(0xFF48D1C2),
                            disabledActiveTrackColor: const Color(0xFF48D1C2),
                            disabledInactiveTrackColor: const Color(0xFF48D1C2),
                            disabledThumbColor: const Color(0xFF48D1C2),
                          ),
                          child: Slider(
                            value: 40.0,
                            min: 0,
                            max: 100,
                            onChanged: null, // non-aktif (UI saja)
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
