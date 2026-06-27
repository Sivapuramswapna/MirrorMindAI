import 'package:flutter/material.dart';

class JournalScreen extends StatefulWidget {
  const JournalScreen({super.key});

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  final TextEditingController journalController =
      TextEditingController();

  String savedJournal = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Journal"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: journalController,
              maxLines: 6,
              decoration: const InputDecoration(
                hintText: "Write your thoughts here...",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  savedJournal = journalController.text;
                });
              },
              child: const Text("Save Journal"),
            ),

            const SizedBox(height: 20),

            Text(
              savedJournal,
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}