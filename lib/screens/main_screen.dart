import 'package:flutter/material.dart';
import 'package:nurik/screens/onboarding_screen.dart';
import 'package:nurik/services/storage_service.dart';
import 'package:nurik/widgets/glass_card.dart';
import 'package:hugeicons/hugeicons.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        actions: [
          IconButton(
            icon: const HugeIcon(icon: HugeIcons.strokeRoundedAiBrain03, color: Colors.black), // AI Icon
            onPressed: () {
               ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('AI Assistant: No anomalies detected in code.')),
              );
            },
            tooltip: 'Ask AI Assistant',
          ),
          IconButton(
            icon: const HugeIcon(icon: HugeIcons.strokeRoundedLogout01, color: Colors.black),
            onPressed: () async {
              await storageService.setSubscribed(false);
              if (context.mounted) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const OnboardingScreen()),
                );
              }
            },
            tooltip: 'Reset Subscription (Test)',
          ),
        ],
      ),
      body: Stack(
        children: [
          // Background Elements
           Positioned(
            top: -100,
            left: -50,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF6A11CB).withOpacity(0.15),
                boxShadow: const [BoxShadow(blurRadius: 100, spreadRadius: 40, color: Color(0xFF6A11CB))],
              ),
            ),
          ),
          Positioned(
            bottom: 200,
            right: -100,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF2575FC).withOpacity(0.15),
                boxShadow: const [BoxShadow(blurRadius: 90, spreadRadius: 30, color: Color(0xFF2575FC))],
              ),
            ),
          ),

          SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _buildSummaryCard(),
                const SizedBox(height: 24),
                const Text(
                  'Recent Generations',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                _buildListItem(0, 'Marketing Copy', 'Generated 2 mins ago', HugeIcons.strokeRoundedMegaphone01),
                _buildListItem(1, 'Python Script', 'Generated 1 hour ago', HugeIcons.strokeRoundedCode),
                _buildListItem(2, 'Email Draft', 'Generated 3 hours ago', HugeIcons.strokeRoundedMail01),
                _buildListItem(3, 'Blog Post', 'Generated yesterday', HugeIcons.strokeRoundedNoteEdit),
                _buildListItem(4, 'Image Generation', 'Generated 2 days ago', HugeIcons.strokeRoundedImage01),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(
            colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF2575FC).withOpacity(0.5),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: FloatingActionButton(
          onPressed: () {},
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: const HugeIcon(icon: HugeIcons.strokeRoundedAdd01, size: 32, color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildSummaryCard() {
    return GlassCard(
      opacity: 0.1,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildStatItem('Credits', '∞', HugeIcons.strokeRoundedEnergy, Colors.amber),
            Container(height: 40, width: 1, color: Colors.white24),
            _buildStatItem('Saved', '12', HugeIcons.strokeRoundedBookmark01, Colors.cyan),
            Container(height: 40, width: 1, color: Colors.white24),
            _buildStatItem('More', 'Pro', HugeIcons.strokeRoundedStar, Colors.purpleAccent),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, dynamic icon, Color color) {
    return Column(
      children: [
        HugeIcon(icon: icon, color: color, size: 28),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.white),
        ),
        Text(
          label,
          style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildListItem(int index, String title, String subtitle, dynamic icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        opacity: 0.05,
        borderRadius: 16,
        padding: EdgeInsets.zero,
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF2575FC).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: HugeIcon(icon: icon, color: const Color(0xFF2575FC), size: 24),
          ),
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          subtitle: Text(
            subtitle,
            style: TextStyle(color: Colors.white.withOpacity(0.5)),
          ),
          trailing: HugeIcon(icon: HugeIcons.strokeRoundedArrowRight01, size: 16, color: Colors.white.withOpacity(0.3)),
          onTap: () {},
        ),
      ),
    );
  }
}

