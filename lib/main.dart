
import 'package:flutter/material.dart';

void main() {
  runApp(const BharatAIOS());
}

class BharatAIOS extends StatelessWidget {
  const BharatAIOS({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BHARAT AI OS',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF081426),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF9933),
          brightness: Brightness.dark,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF10243D),
        title: const Text(
          '🇮🇳 BHARAT AI OS',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.account_circle_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            const SizedBox(height: 15),
            const Text(
              'Namaste! 🙏',
              style: TextStyle(
                fontSize: 29,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Your AI. Your World. Your Future.',
              style: TextStyle(color: Colors.white70, fontSize: 15),
            ),
            const SizedBox(height: 28),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF173C63), Color(0xFF263D65)],
                ),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: Colors.orangeAccent),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.auto_awesome,
                      color: Colors.orangeAccent, size: 38),
                  SizedBox(height: 15),
                  Text(
                    'Meet Bharat AI',
                    style: TextStyle(
                        fontSize: 23, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Your intelligent assistant for learning, work and everyday life.',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            const Text(
              'Explore AI Tools',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 13,
              mainAxisSpacing: 13,
              childAspectRatio: 1.25,
              children: const [
                ToolCard(Icons.chat_bubble_outline, 'AI Chat', 'Ask anything'),
                ToolCard(Icons.mic_none, 'Voice AI', 'Talk to Bharat AI'),
                ToolCard(Icons.school_outlined, 'AI Learning', 'Learn new skills'),
                ToolCard(Icons.document_scanner_outlined, 'AI Documents', 'Create and read'),
                ToolCard(Icons.public, 'AI Research', 'Explore information'),
                ToolCard(Icons.translate, 'Translator', 'Indian languages'),
              ],
            ),
            const SizedBox(height: 25),
            const Center(
              child: Text(
                'MADE IN INDIA 🇮🇳',
                style: TextStyle(
                  color: Colors.orangeAccent,
                  letterSpacing: 2,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ToolCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const ToolCard(this.icon, this.title, this.subtitle, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF142A44),
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.orangeAccent, size: 29),
          const SizedBox(height: 10),
          Text(title,
              style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(subtitle,
              style: const TextStyle(color: Colors.white60, fontSize: 11)),
        ],
      ),
    );
  }
}
