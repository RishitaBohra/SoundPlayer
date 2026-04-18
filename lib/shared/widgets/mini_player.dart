import 'package:flutter/material.dart';
import '../../features/player/mini_player_controller.dart';
import '../../features/player/player_screen.dart';

class MiniPlayer extends StatelessWidget {
  const MiniPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: MiniPlayerController.currentAmbience,
      builder: (context, ambience, _) {
        if (ambience == null) return const SizedBox();

        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => PlayerScreen(ambience: ambience),
              ),
            );
          },
          child: Container(
            height: 60,
            margin: const EdgeInsets.all(10),
            padding: const EdgeInsets.symmetric(horizontal: 15),
            decoration: BoxDecoration(
              color: Colors.black87,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    ambience.title,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),

                ValueListenableBuilder(
                  valueListenable: MiniPlayerController.isPlaying,
                  builder: (context, isPlaying, _) {
                return IconButton(
  icon: Icon(
    isPlaying ? Icons.pause : Icons.play_arrow,
    color: Colors.white,
  ),
  onPressed: () async {
    final player = MiniPlayerController.player;

    if (isPlaying) {
      await player.pause();
      MiniPlayerController.isPlaying.value = false;
    } else {
      await player.resume();
      MiniPlayerController.isPlaying.value = true;
    }
  },
);
                  },
                )
              ],
            ),
          ),
        );
      },
    );
  }
}