// lib/screens/chat_screen.dart

import 'package:flutter/material.dart';
import '../models/issue_model.dart';
import 'healing_screen.dart';

class ChatScreen extends StatefulWidget {
  // ✅ أضيفي هذه المعاملات
  final String clientName;
  final String accountNumber;
  final String iban;
  final String balance;
  final String cardType;
  final String cardNumber;

  const ChatScreen({
    super.key,
    required this.clientName,
    required this.accountNumber,
    required this.iban,
    required this.balance,
    required this.cardType,
    required this.cardNumber,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<Map<String, dynamic>> _messages = [];
  bool _isLoading = false;

  // محاكاة تحليل المشكلة
  Future<IssueModel> _simulateAnalysis(String userMessage) async {
    await Future.delayed(const Duration(seconds: 2));

    // طباعة معلومات العميل للتأكد (تظهر في Terminal)
    print('👤 العميل: ${widget.clientName}');
    print('🏦 الحساب: ${widget.accountNumber}');
    print('💰 الرصيد: ${widget.balance}');

    IssueType type = IssueType.other;
    String intent = 'أخرى';

    if (userMessage.contains('تحويل') || userMessage.contains('حول')) {
      type = IssueType.transfer;
      intent = 'تحويل معلق';
    } else if (userMessage.contains('بطاقة') || userMessage.contains('ضاعت')) {
      type = IssueType.card;
      intent = 'بطاقة مفقودة';
    } else if (userMessage.contains('كلمة السر') ||
        userMessage.contains('نسيت')) {
      type = IssueType.account;
      intent = 'نسيان كلمة السر';
    } else if (userMessage.contains('يعلق') ||
        userMessage.contains('ما يشتغل')) {
      type = IssueType.technical;
      intent = 'مشكلة تقنية';
    }

    return IssueModel(
      id: DateTime.now().toString(),
      type: type,
      userMessage: userMessage,
      intent: intent,
      confidence: 0.9,
      urgency: 'متوسطة',
      solutionSteps: _getMockSteps(type),
      timestamp: DateTime.now(),
    );
  }

  List<String> _getMockSteps(IssueType type) {
    switch (type) {
      case IssueType.transfer:
        return [
          'التحقق من الهوية',
          'التحقق من تفاصيل العملية',
          'إعادة محاولة التحويل',
          'تأكيد نجاح العملية'
        ];
      case IssueType.card:
        return [
          'التحقق من الهوية',
          'تجميد البطاقة',
          'إلغاء البطاقة المفقودة',
          'طلب بطاقة بديلة'
        ];
      case IssueType.account:
        return [
          'التحقق من الهوية',
          'إعادة تعيين كلمة المرور',
          'إرسال رابط إعادة التعيين'
        ];
      case IssueType.technical:
        return [
          'جمع معلومات النظام',
          'تحليل سبب المشكلة',
          'تطبيق الإصلاح المناسب'
        ];
      default:
        return ['تواصل مع خدمة العملاء'];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('المساعد الذكي'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.mic),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('ميزة التسجيل الصوتي قريباً')),
                );
              },
            ),
          ],
        ),
        body: Column(
          children: [
            // ✅ شريط معلومات العميل
            Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Row(
                children: [
                  const Icon(Icons.person, color: Color(0xFF0A2E5C), size: 16),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '${widget.clientName} | حساب: ${widget.accountNumber.substring(0, 4)}****${widget.accountNumber.substring(12)}',
                      style: const TextStyle(
                          fontSize: 12, fontWeight: FontWeight.w500),
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.green.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${widget.balance} ر.س',
                      style:
                          TextStyle(fontSize: 12, color: Colors.green.shade700),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final message = _messages[index];
                  final isUser = message['role'] == 'user';
                  return _buildMessage(
                    message['text'] ?? '',
                    isUser,
                    message['intent'] ?? '',
                  );
                },
              ),
            ),
            _buildMessageInput(),
          ],
        ),
      ),
    );
  }

  Widget _buildMessage(String text, bool isUser, String intent) {
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.8,
        ),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isUser ? Colors.grey[200] : const Color(0xFF0A2E5C),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(12),
            topRight: const Radius.circular(12),
            bottomLeft:
                isUser ? const Radius.circular(12) : const Radius.circular(0),
            bottomRight:
                isUser ? const Radius.circular(0) : const Radius.circular(12),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              text,
              style: TextStyle(
                color: isUser ? Colors.black : Colors.white,
                fontSize: 16,
              ),
            ),
            if (!isUser && intent.isNotEmpty) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.track_changes,
                        color: Colors.white, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      'النية: $intent',
                      style:
                          const TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildMessageInput() {
    return Container(
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.2),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.mic, color: Color(0xFF0A2E5C)),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('التسجيل الصوتي قريباً...')),
              );
            },
          ),
          Expanded(
            child: TextField(
              controller: _messageController,
              decoration: InputDecoration(
                hintText: 'اكتب رسالتك...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                suffixIcon: _isLoading
                    ? const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      )
                    : null,
              ),
              onSubmitted: (_) => _sendMessage(),
            ),
          ),
          const SizedBox(width: 8),
          CircleAvatar(
            backgroundColor: _isLoading ? Colors.grey : const Color(0xFF0A2E5C),
            child: IconButton(
              icon: Icon(
                _isLoading ? Icons.stop : Icons.send,
                color: Colors.white,
              ),
              onPressed: _isLoading ? null : _sendMessage,
            ),
          ),
        ],
      ),
    );
  }

  void _sendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty || _isLoading) return;

    _messageController.clear();

    setState(() {
      _messages.add({'role': 'user', 'text': text});
      _isLoading = true;
    });

    try {
      final issue = await _simulateAnalysis(text);

      setState(() {
        _messages.add({
          'role': 'assistant',
          'text':
              '✅ تم تحديد مشكلتك: ${issue.getTypeName()}.\nجاري التوجه إلى الإصلاح الذاتي...',
          'intent': issue.intent,
        });
      });

      final resultMessage = await Navigator.push<String>(
        context,
        MaterialPageRoute(
          builder: (context) => HealingScreen(issue: issue),
        ),
      );

      if (resultMessage != null && resultMessage.isNotEmpty) {
        setState(() {
          _messages.add({
            'role': 'assistant',
            'text': resultMessage,
            'intent': 'نتيجة الإصلاح',
          });
        });
      } else {
        setState(() {
          _messages.add({
            'role': 'assistant',
            'text': 'تمت عملية الإصلاح. يمكنك متابعة المحادثة.',
            'intent': 'إصلاح مكتمل',
          });
        });
      }
    } catch (e) {
      setState(() {
        _messages.add({
          'role': 'assistant',
          'text': 'حدث خطأ: $e',
        });
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }
}
