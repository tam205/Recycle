import 'package:flutter/material.dart';

class NearbyCollectorsScreen extends StatelessWidget {
  const NearbyCollectorsScreen({super.key});

  static const Color primaryGreen = Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F9F4),
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF43A047), Color(0xFF1B5E20)],
            ),
          ),
        ),
        title: const Text(
          "Nearby Collectors",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: const [
            CollectorCard(
              name: "Eco Collectors Ltd.",
              distance: "1.2 km away",
              rating: "4.8 ⭐",
            ),
            SizedBox(height: 15),
            CollectorCard(
              name: "GreenCycle Uganda",
              distance: "2.5 km away",
              rating: "4.5 ⭐",
            ),
            SizedBox(height: 15),
            CollectorCard(
              name: "Clean Earth Recyclers",
              distance: "3.1 km away",
              rating: "4.7 ⭐",
            ),
          ],
        ),
      ),
    );
  }
}

class CollectorCard extends StatelessWidget {
  final String name;
  final String distance;
  final String rating;

  const CollectorCard({
    super.key,
    required this.name,
    required this.distance,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.green.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 25,
            backgroundColor: Color(0xFFE8F5E9),
            child: Icon(Icons.recycling, color: Color(0xFF2E7D32)),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(distance, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          Column(
            children: [
              Text(rating, style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 5),
              const Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),
        ],
      ),
    );
  }
}
