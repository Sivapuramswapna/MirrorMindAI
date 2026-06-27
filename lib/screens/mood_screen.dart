import 'package:flutter/material.dart';

class MoodScreen extends StatefulWidget {
  const MoodScreen({super.key});

  @override
  State<MoodScreen> createState() => _MoodScreenState();
}

class _MoodScreenState extends State<MoodScreen> {
  String selectedMood = "No Mood Selected";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mood Tracker"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            const Text(
              "How are you feeling today?",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      selectedMood = "😊 Happy";
                    });
                  },
                  child: const Text("😊 Happy"),
                ),

                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      selectedMood = "😢 Sad";
                    });
                  },
                  child: const Text("😢 Sad"),
                ),

                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      selectedMood = "😡 Angry";
                    });
                  },
                  child: const Text("😡 Angry"),
                ),

                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      selectedMood = "😌 Calm";
                    });
                  },
                  child: const Text("😌 Calm"),
                ),
              ],
            ),

            const SizedBox(height: 40),

            Text(
              "Selected Mood:",
              style: TextStyle(
                fontSize: 20,
                color: Colors.grey[700],
              ),
            ),

            const SizedBox(height: 10),

            Text(
              selectedMood,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}