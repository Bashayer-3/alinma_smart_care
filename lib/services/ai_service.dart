import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:file_picker/file_picker.dart';

class AIService {
  // عنوان الخادم:
  // - للمحاكي (Android Emulator): http://10.0.2.2:8000
  // - للجهاز الحقيقي: استخدم عنوان IP حق جهازك (مثلاً http://192.168.1.x:8000)
  static const String baseUrl = 'http://10.0.2.2:8000';

  // 1. إرسال شكوى نصية
  static Future<Map<String, dynamic>> analyzeText(String text) async {
    final response = await http.post(
      Uri.parse('$baseUrl/analyze'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'text': text}),
    );
    return jsonDecode(response.body);
  }

  // 2. إرسال شكوى صوتية
  static Future<Map<String, dynamic>> analyzeAudio(File audioFile) async {
    var request =
        http.MultipartRequest('POST', Uri.parse('$baseUrl/analyze_audio'));
    request.files
        .add(await http.MultipartFile.fromPath('file', audioFile.path));
    var response = await request.send();
    var responseBody = await response.stream.bytesToString();
    return jsonDecode(responseBody);
  }

  // 3. اختيار ملف صوتي من الجهاز
  static Future<File?> pickAudio() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.audio,
    );
    if (result != null) {
      return File(result.files.single.path!);
    }
    return null;
  }
}
