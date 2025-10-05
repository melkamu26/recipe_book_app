import 'package:flutter/material.dart';

// Details screen: emoji header, time/difficulty row, ingredients, instructions
class DetailsScreen extends StatelessWidget {
  final Map<String, String> recipe;

  const DetailsScreen({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    final emoji = recipe["emoji"]!;
    final title = recipe["name"]!;
    final time = recipe["time"]!;
    final diff = recipe["difficulty"]!;
    final ingredients = recipe["ingredients"]!;
    final instructions = recipe["instructions"]!;

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          children: [
            const SizedBox(height: 18),
            // Large emoji "hero"
            Text(emoji, style: const TextStyle(fontSize: 88)),
            const SizedBox(height: 6),
            Text(
              title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 14),

            // Quick facts row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(children: [
                    const Icon(Icons.timer, color: Colors.orange),
                    const SizedBox(width: 6),
                    Text(time, style: const TextStyle(fontWeight: FontWeight.w600)),
                  ]),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  decoration: BoxDecoration(
                    color: Colors.amber.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(children: [
                    const Icon(Icons.star, color: Colors.amber),
                    const SizedBox(width: 6),
                    Text(diff, style: const TextStyle(fontWeight: FontWeight.w600)),
                  ]),
                ),
              ],
            ),

            const SizedBox(height: 18),

            // Sections
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("🧾 Ingredients",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(ingredients, style: const TextStyle(fontSize: 16)),
                  const Divider(height: 28, thickness: 1),

                  const Text("👨‍🍳 Instructions",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(instructions, style: const TextStyle(fontSize: 16, height: 1.4)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}