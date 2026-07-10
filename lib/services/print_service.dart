import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:printing/printing.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'dart:io';
import '../data/database.dart';

class PrintService {
  // إعدادات الطباعة
  static String paperSize = 'A4';
  static String orientation = 'عمودي';
  static bool isColor = true;
  static String margin = 'متوسط';
  static int copies = 1;
  static String quality = 'عالية';
  static bool showFooter = true;
  static bool showImage = true;
  static String fontSize = 'متوسط';

  // ============================================================
  // دالة مساعدة لجلب إعدادات التصميم (لتقليل التكرار)
  // ============================================================
  static Map<String, dynamic> _getPrintConfig() {
    double fSize = fontSize == 'صغير' ? 10 : (fontSize == 'كبير' ? 16 : 13);
    double mSize = margin == 'صغير' ? 20 : (margin == 'كبير' ? 60 : 40);
    return {'fontSize': fSize, 'margin': mSize};
  }

  // ============================================================
  // دالة الطباعة العادية (التقرير)
  // ============================================================
  static Future<void> printStudentReport(
      BuildContext context, Student student) async {
    final fontData =
        await rootBundle.load("assets/fonts/Cairo-VariableFont_slnt,wght.ttf");
    final ttf = pw.Font.ttf(fontData);
    final config = _getPrintConfig();

    final pdf = pw.Document();

    // يمكنك الآن البدء في بناء محتوى الـ PDF باستخدام ttf
    // مثال: pw.Text('الاسم: ${student.fullName}', style: pw.TextStyle(font: ttf))
  }

  // ============================================================
  // دالة الطباعة المخصصة (المصمم)
  // ============================================================
  static Future<void> printCustomLayout(
    BuildContext context,
    Student student,
    List<String> fieldOrder,
    Map<String, dynamic> positions,
  ) async {
    try {
      final fontData = await rootBundle.load("assets/fonts/Cairo-Regular.ttf");
      final ttf = pw.Font.ttf(fontData);
      final config = _getPrintConfig();

      final pdf = pw.Document();

      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          margin: pw.EdgeInsets.all(config['margin']),
          build: (context) {
            return pw.Column(
              children: [
                pw.Text('أعدادية الحرية المهنية المسائية',
                    style: pw.TextStyle(font: ttf, fontSize: 20)),
                pw.Stack(
                  children: [
                    ...fieldOrder.map((fieldName) {
                      final pos = positions[fieldName] ?? {'x': 0.0, 'y': 0.0};
                      return pw.Positioned(
                        left: (pos['x'] as num).toDouble(),
                        top: (pos['y'] as num).toDouble(),
                        child: pw.Text(
                          '${_getLabelForField(fieldName)}: ${_getValueForField(fieldName, student)}',
                          style: pw.TextStyle(
                              font: ttf, fontSize: config['fontSize']),
                        ),
                      );
                    }).toList(),
                  ],
                ),
              ],
            );
          },
        ),
      );

      await Printing.layoutPdf(onLayout: (format) async => pdf.save());
    } catch (e) {
      debugPrint('Error: $e');
    }
  }

  // دوال الربط (تم اختصارها)
  static String _getLabelForField(String field) =>
      {'fullName': 'الاسم', 'grade': 'الصف'}[field] ?? field;
  static String _getValueForField(String field, Student student) =>
      field == 'fullName' ? student.fullName : '';

  // (ضع هنا دالة showPrintSettingsDialog وكل دوال الـ UI التي كتبتها سابقاً)
}
