import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import '../../../data/models/ambience_model.dart';
import '../journal/journal_screen.dart';
import 'mini_player_controller.dart';

class PlayerScreen extends StatefulWidget {
  final Ambience ambience;

  const PlayerScreen({super.key, required this.ambience});

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  final player = MiniPlayerController.player;

  bool isPlaying = false;
  int seconds = 0;
bool isActive = true;
  @override
  void initState() {
    super.initState();
    startSession();
  }

  void startSession() async {
   
    await player.setReleaseMode(ReleaseMode.loop);
  await player.play(
  AssetSource('audio/${widget.ambience.audio}'),
);
await player.resume();
await player.setVolume(100.0);


  MiniPlayerController.currentAmbience.value = widget.ambience;
MiniPlayerController.isPlaying.value = true;
    isPlaying = true;
    startTimer();

   
  }

  void startTimer() {
  isActive = true;

  Future.doWhile(() async {
    await Future.delayed(const Duration(seconds: 1));

  if (!mounted || !isActive || !isPlaying) return false;

    setState(() {
      seconds++;
    });

    if (seconds >= widget.ambience.duration) {
      endSession();
      return false;
    }

    return true;
  });
}

void togglePlay() async {
  final player = MiniPlayerController.player;

  if (MiniPlayerController.isPlaying.value) {
    // ⏸ Pause
    await player.pause();
    MiniPlayerController.isPlaying.value = false;

    setState(() {
      isPlaying = false;
    });
  } else {
    // ▶ Resume
    await player.resume();
    MiniPlayerController.isPlaying.value = true;

    setState(() {
      isPlaying = true;
    });

    startTimer(); 
  }
}

  void endSession() async {
    await player.stop();

  if (!mounted) return;

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (_) => JournalScreen(ambience: widget.ambience),
    ),
  );
  }

  String formatTime(int sec) {
    final m = sec ~/ 60;
    final s = sec % 60;
    return "$m:${s.toString().padLeft(2, '0')}";
  }

  @override
  void dispose() {
     isActive = false;
 
  super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.ambience.duration;

    return Scaffold(
  body: Container(
    width: double.infinity,
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: [
          Color(0xFFdfe9f3),
          Color(0xFFffffff),
        ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ),
    ),
    child: SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Top bar
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Navigator.pop(context),
                ),
                Text(
                  widget.ambience.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                )
              ],
            ),

            const Spacer(),

            // Center icon
            Container(
              height: 120,
              width: 120,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 20,
                  )
                ],
              ),
              child: AnimatedScale(
  scale: isPlaying ? 1.1 : 1.0,
  duration: const Duration(milliseconds: 800),
  child: const Icon(Icons.spa, size: 50),
),
            ),

            const SizedBox(height: 30),

            // Timer
            Text(
              formatTime(seconds),
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "of ${formatTime(widget.ambience.duration)}",
              style: TextStyle(color: Colors.grey[600]),
            ),

            const SizedBox(height: 20),

LinearProgressIndicator(
  value: seconds / widget.ambience.duration,
  minHeight: 6,
  borderRadius: BorderRadius.circular(10),
  backgroundColor: Colors.grey[300],
  valueColor: AlwaysStoppedAnimation(Colors.green),
),

            const SizedBox(height: 30),

            // Play button
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: const CircleBorder(),
                padding: const EdgeInsets.all(20),
              ),
              onPressed: togglePlay,
              child: Icon(
                isPlaying ? Icons.pause : Icons.play_arrow,
                size: 30,
              ),
            ),

            const Spacer(),

            // End button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: endSession,
                child: const Text("End Session"),
              ),
            ),
          ],
        ),
      ),
    ),
  ),
);
  }
}