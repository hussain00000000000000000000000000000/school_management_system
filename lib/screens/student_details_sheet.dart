import 'package:flutter/material.dart';
import 'dart:io';
import '../data/database.dart';
import '../screen2/wagha_kamla.dart';

class StudentDetailsSheet extends StatelessWidget {
  final Student student;
  final Function(int) onDelete;
  final VoidCallback onRefresh;

  const StudentDetailsSheet({
    super.key,
    required this.student,
    required this.onDelete,
    required this.onRefresh,
  });

  static const Color primaryColor = Color(0xFF2563EB);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textMuted = Color(0xFF64748B);

  @override
  Widget build(BuildContext context) {
    String birthDate = 'غير محدد';
    try {
      birthDate = student.birthDate != null
          ? '${student.birthDate!.year}-${student.birthDate!.month.toString().padLeft(2, '0')}-${student.birthDate!.day.toString().padLeft(2, '0')}'
          : 'غير محدد';
    } catch (e) {
      birthDate = 'غير محدد';
    }

    final screenHeight = MediaQuery.of(context).size.height;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
        constraints: BoxConstraints(
          // منح البطاقة مساحة مرنة وممتازة لظهور البيانات بالكامل
          maxHeight: screenHeight * 0.85,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // مقبض السحب العلوي
            Center(
              child: Container(
                width: 48,
                height: 5,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            // الهيدر الرئيسي (صورة الطالب والاسم والعمليات)
            Row(
              children: [
                Container(
                  width: 68,
                  height: 68,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(16),
                    border:
                        Border.all(color: const Color(0xFFE2E8F0), width: 1.5),
                    image: student.imagePath != null &&
                            student.imagePath!.isNotEmpty
                        ? DecorationImage(
                            image: FileImage(File(student.imagePath!)),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: student.imagePath == null || student.imagePath!.isEmpty
                      ? const Icon(Icons.person_rounded,
                          size: 38, color: Color(0xFFCBD5E1))
                      : null,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        student.fullName,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: textDark,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        children: [
                          _buildDetailChip(
                              'رقم القيد: #${student.id}', primaryColor),
                          _buildDetailChip(
                              student.department, const Color(0xFF0284C7)),
                          _buildDetailChip(
                              student.grade, const Color(0xFF475569)),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                    onDelete(student.id);
                  },
                  icon: const Icon(Icons.delete_outline_rounded,
                      color: Colors.redAccent, size: 22),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.red.withOpacity(0.05),
                    padding: const EdgeInsets.all(10),
                  ),
                ),
              ],
            ),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Divider(color: Color(0xFFF1F5F9), thickness: 1.5),
            ),

            // شبكة عرض معلومات مدمجة تضمن عدم اختفاء أو قطع أي نص
            Expanded(
              child: SingleChildScrollView(
                // مسموح بالحركة فقط إذا كانت الشاشة صغيرة جداً لضمان عدم حدوث overflow
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                            child: _buildFlexibleField('اسم الأم الكامل',
                                student.motherName, Icons.female_rounded)),
                        const SizedBox(width: 12),
                        Expanded(
                            child: _buildFlexibleField('تاريخ التولد',
                                birthDate, Icons.calendar_month_rounded)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                            child: _buildFlexibleField('المدرسة السابقة',
                                student.previousSchool, Icons.school_rounded)),
                        const SizedBox(width: 12),
                        Expanded(
                            child: _buildFlexibleField('المدرسة المستضيفة',
                                student.hostSchool, Icons.domain_rounded)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                            child: _buildFlexibleField('رقم الهاتف',
                                student.phone, Icons.phone_android_rounded)),
                        const SizedBox(width: 12),
                        Expanded(
                            child: _buildFlexibleField('عنوان السكن',
                                student.address, Icons.location_on_rounded)),
                      ],
                    ),

                    // حقل الملاحظات الإدارية الممتد
                    if (student.notes != null && student.notes!.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFFBEB),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                              color: const Color(0xFFFEF3C7), width: 1),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.description_rounded,
                                size: 18, color: Color(0xFFD97706)),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'ملاحظات الإدارة:',
                                    style: TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFFB45309),
                                        fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    student.notes!,
                                    style: const TextStyle(
                                        fontSize: 13,
                                        color: Color(0xFF78350F),
                                        fontWeight: FontWeight.w500),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // زر الإجراء الرئيسي
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () async {
                  Navigator.pop(context);
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => EditPrintScreen(
                        student: student,
                        onStudentUpdated: () {},
                      ),
                    ),
                  );
                  if (result == true) onRefresh();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 12, 50, 133),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                icon: const Icon(Icons.credit_card_rounded, size: 20),
                label: const Text(
                  'تعديل البيانات والذهاب للطباعة',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailChip(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.06),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withOpacity(0.15)),
      ),
      child: Text(
        text,
        style:
            TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.bold),
      ),
    );
  }

  // الودجت البديل المرن: يتمدد عمودياً تلقائياً إذا كان النص طويلاً لمنع الاختفاء
  Widget _buildFlexibleField(String title, String? value, IconData icon) {
    final displayValue = (value == null || value.isEmpty) ? 'غير متوفر' : value;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 0.8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 18, color: textMuted),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                      fontSize: 11,
                      color: textMuted,
                      fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 2),
                Text(
                  displayValue,
                  style: const TextStyle(
                    fontSize: 13,
                    color: textDark,
                    fontWeight: FontWeight.bold,
                  ),
                  // إتاحة التفاف النص إلى سطر ثانٍ لو كان العنوان أو الاسم طويلاً لمنع القطع
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textDirection: TextDirection.rtl,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
