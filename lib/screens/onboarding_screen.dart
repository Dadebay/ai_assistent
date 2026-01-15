import 'package:flutter/material.dart';
import 'package:nurik/screens/paywall_screen.dart';
import 'package:nurik/widgets/glass_card.dart';
import 'package:nurik/widgets/gradient_button.dart';
import 'package:hugeicons/hugeicons.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _pages = [
    {
      'title': 'Welcome to AI',
      'body': 'Unlock the true power of artificial intelligence in your pocket.',
      'icon': 'robot',
    },
    {
      'title': 'Smart Automation',
      'body': 'Save hours every day with intelligent workflow automation.',
      'icon': 'rocket',
    },
    {
      'title': 'Premium Insights',
      'body': 'Get deep analytics and insights powered by advanced models.',
      'icon': 'analytics',
    },
  ];

  void _onNext() {
    if (_currentPage < _pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.fastOutSlowIn,
      );
    } else {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => const PaywallScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(1.0, 0.0);
            const end = Offset.zero;
            const curve = Curves.easeInOut;
            var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
            var offsetAnimation = animation.drive(tween);
            return SlideTransition(position: offsetAnimation, child: child);
          },
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Gradient Circles
          Positioned(
            top: -100,
            left: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF6A11CB).withOpacity(0.4),
                boxShadow: const [BoxShadow(blurRadius: 100, spreadRadius: 50, color: Color(0xFF6A11CB))],
              ),
            ),
          ),
          Positioned(
            bottom: -50,
            right: -50,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF2575FC).withOpacity(0.4),
                boxShadow: const [BoxShadow(blurRadius: 100, spreadRadius: 50, color: Color(0xFF2575FC))],
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                const Spacer(),
                SizedBox(
                  height: 450,
                  child: PageView.builder(
                    controller: _controller,
                    onPageChanged: (index) => setState(() => _currentPage = index),
                    itemCount: _pages.length,
                    itemBuilder: (context, index) {
                      return _buildPageContent(
                        title: _pages[index]['title']!,
                        body: _pages[index]['body']!,
                        iconName: _pages[index]['icon']!,
                      );
                    },
                  ),
                ),
                const Spacer(),
                _buildBottomBar(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageContent({required String title, required String body, required String iconName}) {
    dynamic iconData;
    switch (iconName) {
      case 'robot':
        iconData = HugeIcons.strokeRoundedRobotic;
        break;
      case 'rocket':
        iconData = HugeIcons.strokeRoundedRocket01;
        break;
      case 'analytics':
        iconData = HugeIcons.strokeRoundedAnalytics01;
        break;
      default:
        iconData = HugeIcons.strokeRoundedStar;
    }

    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: GlassCard(
        opacity: 0.05,
        blur: 15,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    Theme.of(context).primaryColor.withOpacity(0.2),
                    Colors.blueAccent.withOpacity(0.2),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(context).primaryColor.withOpacity(0.2),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: HugeIcon(icon: iconData, size: 80, color: Colors.white),
            ),
            const SizedBox(height: 40),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              body,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.white.withOpacity(0.7),
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _pages.length,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                height: 6,
                width: _currentPage == index ? 32 : 12,
                decoration: BoxDecoration(
                  color: _currentPage == index ? const Color(0xFF2575FC) : Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(3),
                  boxShadow: _currentPage == index
                      ? [BoxShadow(color: const Color(0xFF2575FC).withOpacity(0.5), blurRadius: 10)]
                      : [],
                ),
              ),
            ),
          ),
          const SizedBox(height: 40),
          GradientButton(
            onPressed: _onNext,
            text: _currentPage == _pages.length - 1 ? 'Get Started' : 'Continue',
          ),
        ],
      ),
    );
  }
}

