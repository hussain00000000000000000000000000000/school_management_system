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
    try {
      final fontData = await rootBundle
          .load("assets/fonts/Cairo-VariableFont_slnt,wght.ttf");
      final ttf = pw.Font.ttf(fontData);
      final config = _getPrintConfig();

      final pdf = pw.Document();

      String birthDate = 'غير محدد';
      try {
        if (student.birthDate != null) {
          birthDate =
              '${student.birthDate!.year}-${student.birthDate!.month.toString().padLeft(2, '0')}-${student.birthDate!.day.toString().padLeft(2, '0')}';
        }
      } catch (e) {
        birthDate = 'غير محدد';
      }

      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          margin: pw.EdgeInsets.all(config['margin']),
          build: (context) {
            return pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Center(
                  child: pw.Column(
                    children: [
                      pw.Text(
                        'أعدادية الحرية المهنية المسائية',
                        style: pw.TextStyle(
                          font: ttf,
                          fontSize: 22,
                          fontWeight: pw.FontWeight.bold,
                          color: isColor ? PdfColors.blue900 : PdfColors.black,
                        ),
                      ),
                      pw.SizedBox(height: 4),
                      pw.Container(
                        width: 100,
                        height: 2,
                        color: isColor ? PdfColors.amber : PdfColors.black,
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text(
                        'بطاقة معلومات الطالب',
                        style: pw.TextStyle(
                          font: ttf,
                          fontSize: 16,
                          fontWeight: pw.FontWeight.bold,
                          color: isColor ? PdfColors.blue900 : PdfColors.black,
                        ),
                      ),
                    ],
                  ),
                ),
                pw.SizedBox(height: 20),
                _buildInfoRow('الاسم الكامل', student.fullName, ttf,
                    config['fontSize'], isColor),
                _buildInfoRow('اسم الأم', student.motherName, ttf,
                    config['fontSize'], isColor),
                _buildInfoRow('تاريخ الميلاد', birthDate, ttf,
                    config['fontSize'], isColor),
                _buildInfoRow('القسم', student.department, ttf,
                    config['fontSize'], isColor),
                _buildInfoRow(
                    'الصف', student.grade, ttf, config['fontSize'], isColor),
                _buildInfoRow('المدرسة السابقة', student.previousSchool ?? '',
                    ttf, config['fontSize'], isColor),
                _buildInfoRow('المدرسة المستضيف', student.hostSchool ?? '', ttf,
                    config['fontSize'], isColor),
                _buildInfoRow('رقم الهاتف', student.phone, ttf,
                    config['fontSize'], isColor),
                _buildInfoRow('العنوان', student.address ?? '', ttf,
                    config['fontSize'], isColor),
                if (student.notes != null && student.notes!.isNotEmpty)
                  _buildInfoRow('الملاحظات', student.notes!, ttf,
                      config['fontSize'], isColor),
                pw.SizedBox(height: 20),
                pw.Divider(),
                if (showFooter)
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text(
                        '📅 تاريخ الطباعة: ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
                        style: pw.TextStyle(
                            font: ttf, fontSize: 10, color: PdfColors.grey600),
                      ),
                      pw.Text(
                        '📄 الصفحة 1 من 1',
                        style: pw.TextStyle(
                            font: ttf, fontSize: 10, color: PdfColors.grey600),
                      ),
                      pw.Text(
                        '🖨️ نظام إدارة المعهد',
                        style: pw.TextStyle(
                            font: ttf, fontSize: 10, color: PdfColors.grey600),
                      ),
                    ],
                  ),
              ],
            );
          },
        ),
      );

      await Printing.layoutPdf(onLayout: (format) async => pdf.save());
    } catch (e) {
      debugPrint('خطأ في طباعة التقرير: $e');
    }
  }

  static pw.Widget _buildInfoRow(
    String label,
    String value,
    pw.Font font,
    double fontSize,
    bool isColor,
  ) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 4),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.SizedBox(
            width: 120,
            child: pw.Text(
              '$label:',
              style: pw.TextStyle(
                font: font,
                fontSize: fontSize,
                fontWeight: pw.FontWeight.bold,
                color: isColor ? PdfColors.blue900 : PdfColors.black,
              ),
            ),
          ),
          pw.Expanded(
            child: pw.Text(
              value.isEmpty ? 'غير محدد' : value,
              style: pw.TextStyle(
                font: font,
                fontSize: fontSize,
                color: isColor ? PdfColors.blue900 : PdfColors.black,
              ),
            ),
          ),
        ],
      ),
    );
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
      final fontData = await rootBundle
          .load("assets/fonts/Cairo-VariableFont_slnt,wght.ttf");
      final ttf = pw.Font.ttf(fontData);
      final config = _getPrintConfig();

      final pdf = pw.Document();

      String birthDate = 'غير محدد';
      try {
        if (student.birthDate != null) {
          birthDate =
              '${student.birthDate!.year}-${student.birthDate!.month.toString().padLeft(2, '0')}-${student.birthDate!.day.toString().padLeft(2, '0')}';
        }
      } catch (e) {
        birthDate = 'غير محدد';
      }

      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          margin: pw.EdgeInsets.all(config['margin']),
          build: (context) {
            return pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Center(
                  child: pw.Column(
                    children: [
                      pw.Text(
                        'أعدادية الحرية المهنية المسائية',
                        style: pw.TextStyle(
                          font: ttf,
                          fontSize: 22,
                          fontWeight: pw.FontWeight.bold,
                          color: isColor ? PdfColors.blue900 : PdfColors.black,
                        ),
                      ),
                      pw.SizedBox(height: 4),
                      pw.Container(
                        width: 100,
                        height: 2,
                        color: isColor ? PdfColors.amber : PdfColors.black,
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text(
                        'بطاقة معلومات الطالب',
                        style: pw.TextStyle(
                          font: ttf,
                          fontSize: 16,
                          fontWeight: pw.FontWeight.bold,
                          color: isColor ? PdfColors.blue900 : PdfColors.black,
                        ),
                      ),
                    ],
                  ),
                ),
                pw.SizedBox(height: 20),

                // ✅ عرض الحقول حسب الترتيب المخصص
                ...fieldOrder.map((field) {
                  return _buildCustomFieldRow(
                    field,
                    student,
                    birthDate,
                    ttf,
                    config['fontSize'],
                    isColor,
                  );
                }).toList(),

                pw.SizedBox(height: 20),
                pw.Divider(),
                if (showFooter)
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text(
                        '📅 تاريخ الطباعة: ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
                        style: pw.TextStyle(
                            font: ttf, fontSize: 10, color: PdfColors.grey600),
                      ),
                      pw.Text(
                        '📄 الصفحة 1 من 1',
                        style: pw.TextStyle(
                            font: ttf, fontSize: 10, color: PdfColors.grey600),
                      ),
                      pw.Text(
                        '🖨️ نظام إدارة المعهد',
                        style: pw.TextStyle(
                            font: ttf, fontSize: 10, color: PdfColors.grey600),
                      ),
                    ],
                  ),
              ],
            );
          },
        ),
      );

      await Printing.layoutPdf(onLayout: (format) async => pdf.save());
    } catch (e) {
      debugPrint('خطأ في الطباعة المخصصة: $e');
    }
  }

  static pw.Widget _buildCustomFieldRow(
    String field,
    Student student,
    String birthDate,
    pw.Font font,
    double fontSize,
    bool isColor,
  ) {
    String label = '';
    String value = '';

    switch (field) {
      case 'name':
        label = 'الاسم الكامل';
        value = student.fullName;
        break;
      case 'mother':
        label = 'اسم الأم';
        value = student.motherName;
        break;
      case 'birthDate':
        label = 'تاريخ الميلاد';
        value = birthDate;
        break;
      case 'department':
        label = 'القسم';
        value = student.department;
        break;
      case 'grade':
        label = 'الصف';
        value = student.grade;
        break;
      case 'previousSchool':
        label = 'المدرسة السابقة';
        value = student.previousSchool ?? 'غير محدد';
        break;
      case 'hostSchool':
        label = 'المدرسة المستضيف';
        value = student.hostSchool ?? 'غير محدد';
        break;
      case 'phone':
        label = 'رقم الهاتف';
        value = student.phone;
        break;
      case 'address':
        label = 'العنوان';
        value = student.address ?? 'غير محدد';
        break;
      case 'notes':
        label = 'الملاحظات';
        value = student.notes ?? 'غير محدد';
        break;
      default:
        return pw.SizedBox();
    }

    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 4),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.SizedBox(
            width: 120,
            child: pw.Text(
              '$label:',
              style: pw.TextStyle(
                font: font,
                fontSize: fontSize,
                fontWeight: pw.FontWeight.bold,
                color: isColor ? PdfColors.blue900 : PdfColors.black,
              ),
            ),
          ),
          pw.Expanded(
            child: pw.Text(
              value.isEmpty ? 'غير محدد' : value,
              style: pw.TextStyle(
                font: font,
                fontSize: fontSize,
                color: isColor ? PdfColors.blue900 : PdfColors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // دالة عرض إعدادات الطباعة (يمكن إضافتها لاحقاً)
  // ============================================================
  static Future<void> showPrintSettingsDialog(
    BuildContext context,
    Student student,
  ) async {
    // هنا يمكن إضافة نافذة إعدادات الطباعة
    await printStudentReport(context, student);
  }
}
