import 'package:flutter/material.dart';
import '../../../data/models/ambience_model.dart';
import '../player/player_screen.dart';

class DetailsScreen extends StatelessWidget {
  final Ambience ambience;

  const DetailsScreen({super.key, required this.ambience});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(ambience.title),
      ),
      body: SingleChildScrollView(
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // 🔥 HERO IMAGE WITH OVERLAY
      Stack(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(24),
              bottomRight: Radius.circular(24),
            ),
            child: Image.network(
              ambience.image,
              height: 280,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 280,
                  color: Colors.grey[300],
                  child: const Icon(Icons.image, size: 50),
                );
              },
            ),
          ),

          // 🌑 Gradient overlay
          Container(
            height: 280,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
              gradient: LinearGradient(
                colors: [
                  Colors.black.withOpacity(0.4),
                  Colors.transparent
                ],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              ),
            ),
          ),

          // 📝 Title on image
          Positioned(
            bottom: 20,
            left: 16,
            right: 16,
            child: Text(
              ambience.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),

      const SizedBox(height: 20),

      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🏷️ Tag + Duration
            Text(
              "${ambience.tag} • ${ambience.duration ~/ 60} min",
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 15),

            // 📄 Description
            Text(
              ambience.description,
              style: const TextStyle(
                fontSize: 16,
                height: 1.4,
              ),
            ),

            const SizedBox(height: 20),

            // 🌿 Chips
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                "Breeze",
                "Warm Light",
                "Mist",
                "Binaural",
                "Soft Rain"
              ]
                  .map((e) => Chip(
                        label: Text(e),
                        backgroundColor: Colors.white,
                      ))
                  .toList(),
            ),

            const SizedBox(height: 30),

            // ▶️ Premium Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          PlayerScreen(ambience: ambience),
                    ),
                  );
                },
                child: const Text(
                  "Start Session",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      )
    ],
  ),
),
    );
  }
}