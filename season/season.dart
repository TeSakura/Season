import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SeasonScreen(),
    );
  }
}

class SeasonScreen extends StatefulWidget {
  const SeasonScreen({super.key});

  @override
  State<SeasonScreen> createState() => _SeasonScreenState();
}

class _SeasonScreenState extends State<SeasonScreen> {
  
  final List<String> cambodiaImages = [
    "assets/summer.png",
    "assets/autumn.png",
    "assets/winter.png",
    "assets/spring.png",
  ];

  int cambodiaIndex = 0;

  
  void nextCambodiaSeason() {
    setState(() {
      cambodiaIndex = (cambodiaIndex + 1) % cambodiaImages.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 50),

            const Text(
              "SEASONS",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                
                buildSeasonCard(
                  imagePath: "assets/winter.png",
                  country: "FRANCE",
                  onTap: null, // Not clickable
                ),

                const SizedBox(width: 25),

                
                buildSeasonCard(
                  imagePath: cambodiaImages[cambodiaIndex],
                  country: "CAMBODIA",
                  onTap: nextCambodiaSeason,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  
  Widget buildSeasonCard({
    required String imagePath,
    required String country,
    VoidCallback? onTap, 
  }) {
    Widget card = Container(
      width: 140,
      height: 300,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Expanded(child: Image.asset(imagePath, fit: BoxFit.cover)),
          Container(
            height: 40,
            alignment: Alignment.center,
            color: Colors.white,
            child: Text(country, style: const TextStyle(fontSize: 18)),
          ),
        ],
      ),
    );

    
    if (onTap == null) return card;

    
    return GestureDetector(onTap: onTap, child: card);
  }
}

