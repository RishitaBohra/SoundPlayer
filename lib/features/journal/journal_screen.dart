import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../data/models/ambience_model.dart';

class JournalScreen extends StatefulWidget {
  final Ambience ambience;

  const JournalScreen({super.key, required this.ambience});

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  final TextEditingController controller = TextEditingController();
  String mood = "Calm";

  void saveEntry() {
    final box = Hive.box('journal');

    box.add({
      "text": controller.text,
      "mood": mood,
      "title": widget.ambience.title,
      "time": DateTime.now().toString(),
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Reflection")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              "What is gently present with you right now?",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: controller,
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: "Write here...",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            DropdownButton<String>(
              value: mood,
              items: ["Calm", "Grounded", "Energized", "Sleepy"]
                  .map((m) => DropdownMenuItem(value: m, child: Text(m)))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  mood = value!;
                });
              },
            ),

            const Spacer(),

            ElevatedButton(
              onPressed: saveEntry,
              child: const Text("Save"),
            )
          ],
        ),
      ),
    );
  }
}