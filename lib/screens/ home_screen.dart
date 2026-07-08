import 'package:flutter/material.dart';
import 'chat_screen.dart';
import 'healing_screen.dart';
import 'analytics_screen.dart';
import 'predictive_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Alinma SmartCare'),
          actions: [
            IconButton(
              icon: const Icon(Icons.notifications_none),
              onPressed: () {},
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView(
            children: [
              const Text('مرحبا، بشاير',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              const Text('Good Morning',
                  style: TextStyle(fontSize: 16, color: Colors.grey)),
              const SizedBox(height: 20),
              // بطاقة الرصيد
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0A2E5C), Color(0xFF1A4A7A)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('الحساب الجاري',
                        style: TextStyle(color: Colors.white70)),
                    Text('Current Account',
                        style: TextStyle(color: Colors.white54)),
                    SizedBox(height: 8),
                    Text('SAR 42,300.25',
                        style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.white)),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildQuickAction(Icons.account_balance, 'Accounts'),
                  _buildQuickAction(Icons.credit_card, 'Cards'),
                  _buildQuickAction(Icons.swap_horiz, 'Transfers'),
                  _buildQuickAction(Icons.payment, 'Payments'),
                ],
              ),
              const SizedBox(height: 30),
              _buildFeatureCard(
                title: 'المساعد الذكي',
                subtitle: 'Ask about any service or issue',
                icon: Icons.chat_bubble_outline,
                buttonText: 'ابدأ المحادثة',
                color: const Color(0xFFE8F0FE),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ChatScreen()),
                  );
                },
              ),
              const SizedBox(height: 16),
              _buildFeatureCard(
                title: 'الإصلاح الذاتي الفوري',
                subtitle:
                    'Solve your issues automatically in less than a minute',
                icon: Icons.auto_awesome,
                buttonText: 'تشغيل الإصلاح',
                color: const Color(0xFFE6F7EE),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const HealingScreen()),
                  );
                },
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const AnalyticsScreen()),
                        );
                      },
                      icon: const Icon(Icons.analytics),
                      label: const Text('التحليلات'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0A2E5C),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const PredictiveScreen()),
                        );
                      },
                      icon: const Icon(Icons.trending_up),
                      label: const Text('التنبؤات'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0A2E5C),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickAction(IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor: Colors.grey[200],
          child: Icon(icon, color: const Color(0xFF0A2E5C)),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  Widget _buildFeatureCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required String buttonText,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(icon, color: const Color(0xFF0A2E5C)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(subtitle, style: const TextStyle(fontSize: 12)),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: onTap,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0A2E5C),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: Text(buttonText),
          ),
        ],
      ),
    );
  }
}
