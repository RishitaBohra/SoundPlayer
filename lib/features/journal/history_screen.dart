import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'journal_detail_screen.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Hive.box('journal');

    return Scaffold(
      appBar: AppBar(title: const Text("Journal History")),
      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (context, Box box, _) {
          if (box.isEmpty) {
            return const Center(
              child: Text("No reflections yet"),
            );
          }

          return ListView.builder(
            itemCount: box.length,
            itemBuilder: (context, index) {
              final item = box.getAt(index);

              return ListTile(
                title: Text(item['title']),
                subtitle: Text(item['text']),
                trailing: Text(item['mood']),
                onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => JournalDetailScreen(entry: item),
      ),
    );
  },
              );
            },
          );
        },
      ),
    );
  }
}