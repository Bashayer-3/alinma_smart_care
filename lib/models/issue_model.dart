// lib/models/issue_model.dart

import 'package:flutter/material.dart';

enum IssueType {
  transfer, // تحويلات
  card, // بطاقات
  account, // حسابات
  technical, // شكاوى فنية
  other, // أخرى
}

class IssueModel {
  final String id;
  final IssueType type;
  final String userMessage;
  final String intent; // النية المستخرجة من النموذج
  final double confidence; // نسبة الثقة
  final String urgency; // عالية، متوسطة، منخفضة
  final List<String> solutionSteps; // خطوات الحل
  final DateTime timestamp;

  IssueModel({
    required this.id,
    required this.type,
    required this.userMessage,
    required this.intent,
    required this.confidence,
    required this.urgency,
    required this.solutionSteps,
    required this.timestamp,
  });

  // إنشاء مشكلة افتراضية للعرض
  factory IssueModel.defaultIssue() {
    return IssueModel(
      id: DateTime.now().toString(),
      type: IssueType.other,
      userMessage: 'مشكلة نموذجية',
      intent: 'أخرى',
      confidence: 0.9,
      urgency: 'متوسطة',
      solutionSteps: [
        'التحقق من الهوية',
        'تحليل المشكلة',
        'تطبيق الحل المناسب',
        'تأكيد حل المشكلة'
      ],
      timestamp: DateTime.now(),
    );
  }

  // تحويل الكائن إلى Map (لتخزينه في قاعدة البيانات)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.toString(),
      'userMessage': userMessage,
      'intent': intent,
      'confidence': confidence,
      'urgency': urgency,
      'solutionSteps': solutionSteps,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  // إنشاء كائن من Map (عند قراءته من قاعدة البيانات)
  factory IssueModel.fromJson(Map<String, dynamic> json) {
    return IssueModel(
      id: json['id'],
      type: _stringToIssueType(json['type']),
      userMessage: json['userMessage'],
      intent: json['intent'],
      confidence: json['confidence'].toDouble(),
      urgency: json['urgency'],
      solutionSteps: List<String>.from(json['solutionSteps']),
      timestamp: DateTime.parse(json['timestamp']),
    );
  }

  // تحويل النص إلى enum
  static IssueType _stringToIssueType(String type) {
    switch (type) {
      case 'IssueType.transfer':
        return IssueType.transfer;
      case 'IssueType.card':
        return IssueType.card;
      case 'IssueType.account':
        return IssueType.account;
      case 'IssueType.technical':
        return IssueType.technical;
      default:
        return IssueType.other;
    }
  }

  // الحصول على اسم المشكلة بالعربية
  String getTypeName() {
    switch (type) {
      case IssueType.transfer:
        return 'تحويلات';
      case IssueType.card:
        return 'بطاقات';
      case IssueType.account:
        return 'حسابات';
      case IssueType.technical:
        return 'شكاوى فنية';
      default:
        return 'أخرى';
    }
  }

  // الحصول على أيقونة المشكلة
  IconData getTypeIcon() {
    switch (type) {
      case IssueType.transfer:
        return Icons.swap_horiz;
      case IssueType.card:
        return Icons.credit_card;
      case IssueType.account:
        return Icons.account_balance;
      case IssueType.technical:
        return Icons.build;
      default:
        return Icons.help_outline;
    }
  }

  // الحصول على لون المشكلة
  Color getTypeColor() {
    switch (type) {
      case IssueType.transfer:
        return Colors.blue;
      case IssueType.card:
        return Colors.orange;
      case IssueType.account:
        return Colors.green;
      case IssueType.technical:
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
