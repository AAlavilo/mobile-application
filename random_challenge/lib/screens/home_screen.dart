import 'package:flutter/material.dart';
import '../models/challenge.dart';
import '../services/challenge_service.dart';
import '../widgets/challenge_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ChallengeService _challengeService = ChallengeService();
  late Challenge _todayChallenge;

  @override
  void initState() {
    super.initState();
    _todayChallenge = _challengeService.getRandomChallenge('');
  }

  void _getNewChallenge() {
    setState(() {
      _todayChallenge = _challengeService.getRandomChallenge('');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Challenge'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ChallengeCard(challenge: _todayChallenge),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 100,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildCategoryButton('Fitness'),
                _buildCategoryButton('Creativity'),
                _buildCategoryButton('Kindness'),
                _buildCategoryButton('Mindfulness'),
              ],
            ),
          ),
          const Spacer(),
          // Placeholder for ad banner
          Container(
            color: Colors.grey[300],
            height: 60,
            child: const Center(child: Text('Ad Banner Here')),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _getNewChallenge,
        child: const Icon(Icons.refresh),
      ),
    );
  }

  Widget _buildCategoryButton(String category) {
    return Padding(
      padding: const EdgeInsets.only(right: 12.0),
      child: ElevatedButton(
        onPressed: () {
          setState(() {
            _todayChallenge = _challengeService.getRandomChallenge(category);
          });
        },
        child: Text(category),
      ),
    );
  }
}
