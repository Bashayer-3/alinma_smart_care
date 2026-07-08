import 'package:flutter/material.dart';

class HealingScreen extends StatefulWidget {
  const HealingScreen({super.key});

  @override
  State<HealingScreen> createState() => _HealingScreenState();
}

class _HealingScreenState extends State<HealingScreen> {
  int _currentStep = 0;
  final List<String> _steps = [
    'التحقق من الهوية',
    'التحقق من تفاصيل العملية',
    'الاتصال بالنظام المصرفي',
    'تنفيذ الإصلاح',
    'إنهاء العملية',
  ];
  final List<String> _stepsEn = [
    'Verifying Identity',
    'Checking Transaction Details',
    'Connecting to Banking System',
    'Executing Self-Healing',
    'Finalizing Process',
  ];

  @override
  void initState() {
    super.initState();
    _simulateHealing();
  }

  void _simulateHealing() async {
    for (int i = 0; i < _steps.length; i++) {
      await Future.delayed(const Duration(seconds: 1));
      if (mounted) {
        setState(() {
          _currentStep = i + 1;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('الإصلاح الذاتي الفوري'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'جاري معالجة المشكلة...',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const Text(
                'Processing your issue...',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 40),
              ...List.generate(_steps.length, (index) {
                bool isCompleted = index < _currentStep;
                bool isActive = index == _currentStep - 1;
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12.0),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isCompleted
                              ? Colors.green
                              : isActive
                                  ? const Color(0xFF0A2E5C)
                                  : Colors.grey[300],
                          border: Border.all(
                            color: isActive
                                ? const Color(0xFF0A2E5C)
                                : Colors.transparent,
                            width: 3,
                          ),
                        ),
                        child: Center(
                          child: isCompleted
                              ? const Icon(Icons.check, color: Colors.white)
                              : isActive
                                  ? const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : Text(
                                      '${index + 1}',
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                      ),
                                    ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _steps[index],
                              style: TextStyle(
                                fontWeight: isActive || isCompleted
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                color: isCompleted
                                    ? Colors.green
                                    : isActive
                                        ? const Color(0xFF0A2E5C)
                                        : Colors.grey,
                              ),
                            ),
                            Text(
                              _stepsEn[index],
                              style: TextStyle(
                                fontSize: 12,
                                color: isCompleted
                                    ? Colors.green.shade300
                                    : isActive
                                        ? Colors.grey[700]
                                        : Colors.grey[400],
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (isCompleted)
                        const Icon(Icons.check_circle,
                            color: Colors.green, size: 20),
                    ],
                  ),
                );
              }),
              const Spacer(),
              if (_currentStep == _steps.length)
                Center(
                  child: Column(
                    children: [
                      const Icon(Icons.check_circle_outline,
                          color: Colors.green, size: 60),
                      const SizedBox(height: 16),
                      const Text(
                        'تم حل المشكلة بنجاح!',
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0A2E5C),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 40, vertical: 12),
                        ),
                        child: const Text('رجوع للرئيسية'),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}