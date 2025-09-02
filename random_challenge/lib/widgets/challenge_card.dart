import 'package:flutter/material.dart';
import '../models/challenge.dart';

class ChallengeCard extends StatelessWidget {
  final Challenge challenge;
  const ChallengeCard({super.key, required this.challenge});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              challenge.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              challenge.description,
              style: const TextStyle(fontSize: 16),
            ),
            if (challenge.isPremium)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Chip(
                  label: const Text('Premium'),
                  backgroundColor: Colors.amber,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
