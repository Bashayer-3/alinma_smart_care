import 'package:flutter/material.dart';
import '../models/issue_model.dart';
import '../services/self_healing_service.dart';

class HealingScreen extends StatefulWidget {
  final IssueModel issue;

  const HealingScreen({super.key, required this.issue});

  @override
  State<HealingScreen> createState() => _HealingScreenState();
}

class _HealingScreenState extends State<HealingScreen> {
  int _currentStep = 0;
  List<String> _steps = [];
  Map<String, dynamic> _healingResult = {};
  bool _isComplete = false;

  final SelfHealingService _healingService = SelfHealingService();

  @override
  void initState() {
    super.initState();
    _startHealing();
  }

  void _startHealing() async {
    setState(() {
      _currentStep = 0;
    });

    final steps = widget.issue.solutionSteps;

    for (int i = 0; i < steps.length; i++) {
      await Future.delayed(const Duration(seconds: 1));
      if (mounted) {
        setState(() {
          _currentStep = i + 1;
          _steps = steps;
        });
      }
    }

    final result = await _healingService.healIssue(widget.issue);

    if (mounted) {
      setState(() {
        _healingResult = result;
        _isComplete = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final issue = widget.issue;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('الإصلاح الذاتي الفوري'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context, null),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(issue.getTypeIcon(), color: issue.getTypeColor()),
                  const SizedBox(width: 8),
                  Text(
                    issue.getTypeName(),
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: issue.getTypeColor().withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'الثقة: ${(issue.confidence * 100).toInt()}%',
                      style:
                          TextStyle(color: issue.getTypeColor(), fontSize: 12),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                issue.userMessage,
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.track_changes,
                        size: 16, color: Colors.blue),
                    const SizedBox(width: 4),
                    Text('النية: ${issue.intent}',
                        style: const TextStyle(fontSize: 12)),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              if (!_isComplete) ...[
                const Text('جاري معالجة المشكلة...',
                    style:
                        TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const Text('Processing your issue...',
                    style: TextStyle(fontSize: 14, color: Colors.grey)),
              ] else ...[
                Row(
                  children: [
                    Icon(_healingResult['icon'] ?? Icons.check_circle,
                        color: _healingResult['color'] ?? Colors.green),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(_healingResult['message'] ?? 'تم حل المشكلة',
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 30),
              ...List.generate(
                (_steps.isNotEmpty ? _steps : issue.solutionSteps).length,
                (index) {
                  final isCompleted = index < _currentStep;
                  final isActive = index == _currentStep - 1 && !_isComplete;
                  final stepText =
                      (_steps.isNotEmpty ? _steps : issue.solutionSteps)[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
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
                              width: 2,
                            ),
                          ),
                          child: Center(
                            child: isCompleted
                                ? const Icon(Icons.check,
                                    color: Colors.white, size: 18)
                                : isActive
                                    ? const SizedBox(
                                        width: 18,
                                        height: 18,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.white,
                                        ),
                                      )
                                    : Text('${index + 1}',
                                        style: TextStyle(
                                            color: Colors.grey[600],
                                            fontSize: 12)),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            stepText,
                            style: TextStyle(
                              fontWeight: isCompleted || isActive
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                              color: isCompleted
                                  ? Colors.green
                                  : isActive
                                      ? const Color(0xFF0A2E5C)
                                      : Colors.grey[600],
                            ),
                          ),
                        ),
                        if (isCompleted)
                          const Icon(Icons.check_circle,
                              color: Colors.green, size: 18),
                      ],
                    ),
                  );
                },
              ),
              const Spacer(),
              if (_isComplete) ...[
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.green.shade200),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Icon(_healingResult['icon'] ?? Icons.check_circle,
                              color: _healingResult['color'] ?? Colors.green),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _healingResult['result'] ??
                                  'تم حل المشكلة بنجاح!',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: _healingResult['color'] ?? Colors.green,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                Navigator.pop(
                                    context,
                                    _healingResult['result'] ??
                                        'تم حل مشكلتك بنجاح ✅');
                              },
                              icon: const Icon(Icons.chat),
                              label: const Text('العودة للمحادثة'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF0A2E5C),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 12),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {
                                Navigator.popUntil(
                                    context, (route) => route.isFirst);
                              },
                              icon: const Icon(Icons.home),
                              label: const Text('الرئيسية'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
