import '../models/challenge.dart';
import 'dart:math';

class ChallengeService {
  final List<Challenge> _allChallenges = [
    Challenge(id: '1', title: 'Do 10 push-ups', description: 'Simple fitness challenge', category: 'Fitness'),
    Challenge(id: '2', title: 'Draw something', description: 'Get creative', category: 'Creativity'),
    // Add more challenges here
  ];

  Challenge getRandomChallenge(String category) {
    var filtered = _allChallenges.where((c) => c.category == category).toList();
    if (filtered.isEmpty) filtered = _allChallenges;
    final random = Random();
    return filtered[random.nextInt(filtered.length)];
  }
}