import 'package:flutter/material.dart';
import 'package:nurik/screens/main_screen.dart';
import 'package:nurik/services/storage_service.dart';
import 'package:nurik/widgets/glass_card.dart';
import 'package:nurik/widgets/gradient_button.dart';
import 'package:hugeicons/hugeicons.dart';

class PaywallScreen extends StatefulWidget {
  const PaywallScreen({super.key});

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  int _selectedOption = 1; // 0 for Month, 1 for Year (default)
  bool _isLoading = false;

  Future<void> _restorePurchase() async {
    setState(() => _isLoading = true);
    // Emulate restore purchase
    debugPrint("Restoring purchase...");
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Purchases restored successfully')),
      );
    }
  }

  Future<void> _onContinue() async {
    setState(() => _isLoading = true);
    // Emulate purchase
    await Future.delayed(const Duration(seconds: 1)); // Fake network delay
    await storageService.setSubscribed(true);

    if (mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const MainScreen()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Gradient Ambience
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF6A11CB).withOpacity(0.3),
                boxShadow: const [BoxShadow(blurRadius: 100, spreadRadius: 50, color: Color(0xFF6A11CB))],
              ),
            ),
          ),
           Positioned(
            bottom: 100,
            left: -50,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF2575FC).withOpacity(0.2),
                boxShadow: const [BoxShadow(blurRadius: 80, spreadRadius: 40, color: Color(0xFF2575FC))],
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: IconButton(
                      onPressed: () {
                        if (Navigator.canPop(context)) Navigator.pop(context);
                      },
                      icon: const HugeIcon(icon: HugeIcons.strokeRoundedCancel01, color: Colors.white70),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Unlock Unlimited\nPower',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildFeatureRow('Unlimited AI generations'),
                  _buildFeatureRow('Advanced models (GPT-4)'),
                  _buildFeatureRow('Faster response speed'),
                  _buildFeatureRow('No ads & Priority support'),
                  
                  const Spacer(),
                  
                  _buildOptionCard(
                    index: 0,
                    title: 'Monthly',
                    price: '\$9.99',
                    description: 'Billed monthly',
                  ),
                  const SizedBox(height: 16),
                  _buildOptionCard(
                    index: 1,
                    title: 'Yearly',
                    price: '\$49.99',
                    description: 'Billed yearly',
                    badge: 'SAVE 50%',
                    isBestValue: true,
                  ),
                  
                  const Spacer(),
                  
                  GradientButton(
                    onPressed: _onContinue,
                    text: 'Continue',
                    isLoading: _isLoading,
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: TextButton(
                      onPressed: _restorePurchase,
                      child: Text(
                        'Restore Purchase',
                        style: TextStyle(color: Colors.white.withOpacity(0.6)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: Text(
                      'Terms of Use  •  Privacy Policy',
                      style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureRow(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: const Color(0xFF2575FC).withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const HugeIcon(icon: HugeIcons.strokeRoundedTick02, color: Color(0xFF2575FC), size: 16),
          ),
          const SizedBox(width: 12),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white70, 
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionCard({
    required int index,
    required String title,
    required String price,
    required String description,
    String? badge,
    bool isBestValue = false,
  }) {
    final isSelected = _selectedOption == index;
    final primaryColor = Theme.of(context).primaryColor;

    return GestureDetector(
      onTap: () => setState(() => _selectedOption = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        child: GlassCard(
          padding: const EdgeInsets.all(20),
          color: isSelected ? primaryColor.withOpacity(0.2) : Colors.transparent,
          opacity: isSelected ? 0.15 : 0.05,
          borderRadius: 20,
          child: Container(
            decoration: isSelected && isBestValue ? BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: primaryColor.withOpacity(0.3),
                  blurRadius: 15,
                  spreadRadius: -5,
                )
              ]
            ) : null,
            child: Row(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? primaryColor : Colors.white24,
                      width: 2,
                    ),
                  ),
                  child: isSelected
                      ? Center(
                          child: Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: primaryColor,
                            ),
                          ),
                        )
                      : null,
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      description,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      price,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Colors.white,
                      ),
                    ),
                    if (badge != null)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFF2575FC),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          badge,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

