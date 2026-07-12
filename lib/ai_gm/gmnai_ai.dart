// ============================================================
// ملف واحد متكامل للذكاء الاصطناعي - الخدمة + الشاشة
// lib/ai_gm/ai_screen.dart
// ============================================================

import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

// ============================================================
// الجزء 1: خدمة Vertex AI
// ============================================================
class AIService {
  // ✅ مفتاح Vertex AI (يبدأ بـ AQ.)
  static const String apiKey =
      'AQ.Ab8RN6KjKSE_AYMJcJtw4MvaDAV67msXVaxUdMKPnQaeOToYxA';

  // ✅ معلومات المشروع
  static const String projectId = '869394791356';
  static const String location = 'us-central1';
  static const String model = 'gemini-1.5-flash';

  // عنوان API
  static String get _baseUrl =>
      'https://$location-aiplatform.googleapis.com/v1/projects/$projectId/locations/$location/publishers/google/models/$model:generateContent';

  // الدالة الرئيسية لتحليل الصورة
  static Future<String?> analyzeSchoolData(Uint8List imageBytes) async {
    try {
      final base64Image = base64Encode(imageBytes);
      final mimeType = _detectMimeType(imageBytes);

      print('📤 إرسال طلب إلى Vertex AI...');
      print('📁 المشروع: $projectId');
      print('📍 المنطقة: $location');

      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {
          'Content-Type': 'application/json; charset=utf-8',
          'Authorization': 'Bearer $apiKey',
          'X-Goog-User-Project': projectId,
        },
        body: jsonEncode({
          'contents': [
            {
              'parts': [
                {'text': _getPrompt()},
                {
                  'inline_data': {
                    'mime_type': mimeType,
                    'data': base64Image,
                  }
                }
              ]
            }
          ],
          'generationConfig': {
            'temperature': 0.2,
            'maxOutputTokens': 1024,
          }
        }),
      );

      print('📥 استجابة من Vertex AI: ${response.statusCode}');

      if (response.statusCode == 200) {
        return _extractJsonFromResponse(response);
      } else {
        print('❌ خطأ HTTP: ${response.statusCode}');
        print('📝 الرد: ${response.body}');
        return null;
      }
    } catch (e) {
      print('❌ استثناء: $e');
      return null;
    }
  }

  static String _getPrompt() {
    return '''
      أنت مساعد ذكي متخصص في استخراج بيانات الطلاب من الصور.
      
      المطلوب: استخرج من الصورة المعلومات التالية بصيغة JSON فقط:
      
      {
        "fullName": "",
        "motherName": "",
        "birthDate": "",
        "department": "",
        "grade": "",
        "previousSchool": "",
        "hostSchool": "",
        "phone": "",
        "address": ""
      }
      
      القواعد:
      1. أعد النتيجة بصيغة JSON فقط
      2. لا تكتب أي شيء خارج JSON
      3. إذا لم تجد معلومة اترك الحقل فارغاً ("")
      4. تاريخ الميلاد بصيغة YYYY-MM-DD
    ''';
  }

  static String _detectMimeType(Uint8List bytes) {
    if (bytes.length > 4) {
      if (bytes[0] == 0x89 &&
          bytes[1] == 0x50 &&
          bytes[2] == 0x4E &&
          bytes[3] == 0x47) {
        return 'image/png';
      }
      if (bytes[0] == 0x52 &&
          bytes[1] == 0x49 &&
          bytes[2] == 0x46 &&
          bytes[3] == 0x46) {
        return 'image/webp';
      }
    }
    return 'image/jpeg';
  }

  static String? _extractJsonFromResponse(http.Response response) {
    try {
      final data = jsonDecode(response.body);
      final text =
          data['candidates']?[0]?['content']?['parts']?[0]?['text'] ?? '';

      print('📝 الرد من Vertex AI:');
      print('─' * 50);
      print(text);
      print('─' * 50);

      final jsonStart = text.indexOf('{');
      final jsonEnd = text.lastIndexOf('}') + 1;

      if (jsonStart != -1 && jsonEnd > jsonStart) {
        final jsonString = text.substring(jsonStart, jsonEnd);
        jsonDecode(jsonString);
        return jsonString;
      }
      return text;
    } catch (e) {
      print('⚠️ خطأ في استخراج JSON: $e');
      return null;
    }
  }
}

// ============================================================
// الجزء 2: واجهة المستخدم (الشاشة)
// ============================================================
class AIScreen extends StatefulWidget {
  const AIScreen({super.key}); // ✅ const constructor

  @override
  State<AIScreen> createState() => _AIScreenState();
}

class _AIScreenState extends State<AIScreen> {
  final TextEditingController _controller = TextEditingController(
    text: "📷 اختر صورة للتحليل...",
  );
  bool _isLoading = false;

  Future<void> _pickAndAnalyze() async {
    setState(() {
      _isLoading = true;
      _controller.text = "⏳ جاري التحليل...";
    });

    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 80,
      );

      if (image != null) {
        final bytes = await image.readAsBytes();
        final result = await AIService.analyzeSchoolData(bytes);

        if (result != null) {
          try {
            final parsedJson = jsonDecode(result);
            final encoder = const JsonEncoder.withIndent('  ');
            setState(() => _controller.text = encoder.convert(parsedJson));
          } catch (e) {
            setState(() => _controller.text = result);
          }
        } else {
          setState(() => _controller.text =
              "❌ فشل التحليل. تأكد من اتصال الإنترنت أو وضوح الصورة.");
        }
      } else {
        setState(() => _controller.text = "⚠️ لم يتم اختيار أي صورة.");
      }
    } catch (e) {
      setState(() => _controller.text = "❌ حدث خطأ: $e");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('🤖 المساعد الذكي'),
        backgroundColor: const Color(0xFF1A237E),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ بطاقة معلومات
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.08),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.blue.withOpacity(0.15)),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline_rounded, color: Colors.blue[700]),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'اختر صورة واضحة تحتوي على بيانات الطالب',
                      style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // ✅ زر اختيار الصورة
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: _isLoading ? null : _pickAndAnalyze,
                icon: _isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.image_search_rounded),
                label: Text(
                  _isLoading ? 'جاري التحليل...' : '📸 اختيار صورة وتحليلها',
                  style: const TextStyle(fontSize: 15),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 146, 138, 112),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // ✅ عنوان النتائج
            const Text(
              '📊 نتيجة التحليل:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Color(0xFF1A237E),
              ),
            ),
            const SizedBox(height: 10),

            // ✅ صندوق النتائج
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: SingleChildScrollView(
                  child: Text(
                    _controller.text,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.6,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
