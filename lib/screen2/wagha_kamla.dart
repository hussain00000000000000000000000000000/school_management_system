// lib/screen2/wagha_kamla.dart

import 'package:flutter/material.dart';
import '../data/database.dart';
import '../services/edit_student_info.dart';
import '../services/add_field_dialog.dart';
import '../services/print_service.dart';
import 'dart:io';

class EditPrintScreen extends StatelessWidget {
  final Student student;
  final VoidCallback? onStudentUpdated;

  const EditPrintScreen({
    super.key,
    required this.student,
    this.onStudentUpdated,
  });

  @override
  Widget build(BuildContext context) {
    const Color primaryBlue = Color(0xFF1B2E85);
    const Color goldenColor = Color(0xFFC5A059);
    const Color backgroundColor = Color(0xFFE9ECF0);
    const Color cardBgColor = Colors.white;
    const Color inputFieldBg = Color(0xFFF8FAFC);

    String birthDate = 'غير محدد';
    try {
      if (student.birthDate != null) {
        birthDate =
            '${student.birthDate!.year}-${student.birthDate!.month.toString().padLeft(2, '0')}-${student.birthDate!.day.toString().padLeft(2, '0')}';
      }
    } catch (e) {
      birthDate = 'غير محدد';
    }

    Future<void> _printCard() async {
      final List<String> fieldOrder = [
        'name',
        'mother',
        'birthDate',
        'department',
        'grade',
        'previousSchool',
        'hostSchool',
        'phone',
        'address',
        'notes',
      ];
      final Map<String, dynamic> positions = {};
      await PrintService.printCustomLayout(
          context, student, fieldOrder, positions);
    }

    void _openEditStudent() {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => EditStudentInfoScreen(
            student: student,
            onSaved: () {
              if (onStudentUpdated != null) {
                onStudentUpdated!();
              }
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('✅ تم تحديث بيانات الطالب'),
                  backgroundColor: Colors.green,
                ),
              );
              Navigator.pop(context, true);
            },
          ),
        ),
      );
    }

    void _openAddFieldDialog() {
      showDialog(
        context: context,
        builder: (context) => AddFieldDialog(
          onFieldAdded: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('✅ تم إضافة الحقل الجديد'),
                backgroundColor: Colors.green,
              ),
            );
          },
        ),
      );
    }

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: backgroundColor,
        appBar: AppBar(
          backgroundColor: primaryBlue,
          elevation: 0,
          centerTitle: true,
          title: const Text('مصمم البطاقة ومعاينة الطباعة',
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context)),
        ),
        body: Row(
          children: [
            // =============================================
            // القائمة الجانبية (مفعلة)
            // =============================================
            Container(
              width: 300,
              decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border(
                      left: BorderSide(color: Colors.grey.shade300, width: 1))),
              child: Column(
                children: [
                  // رأس القائمة
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: primaryBlue.withOpacity(0.05),
                      border: Border(
                        bottom:
                            BorderSide(color: Colors.grey.shade200, width: 1),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.menu_rounded, color: primaryBlue),
                        const SizedBox(width: 10),
                        const Text(
                          'الإجراءات',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          _buildActionCard(
                              icon: Icons.edit_note_rounded,
                              title: 'تعديل معلومات الطالب',
                              color: Colors.blue.shade700,
                              onTap: _openEditStudent),
                          _buildActionCard(
                              icon: Icons.local_print_shop_rounded,
                              title: 'طباعة البطاقة',
                              color: Colors.green.shade700,
                              onTap: _printCard),
                          _buildActionCard(
                              icon: Icons.add_circle_outline_rounded,
                              title: 'إضافة حقل جديد',
                              color: Colors.purple.shade700,
                              onTap: _openAddFieldDialog),
                          const Divider(height: 30),
                          _buildActionCard(
                              icon: Icons.restore_rounded,
                              title: 'إعادة تعيين التصميم',
                              color: Colors.orange.shade700,
                              onTap: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('🔄 تم إعادة تعيين التصميم'),
                                    backgroundColor: Colors.orange,
                                  ),
                                );
                              }),
                          _buildActionCard(
                              icon: Icons.save_rounded,
                              title: 'حفظ التصميم',
                              color: Colors.teal.shade700,
                              onTap: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('✅ تم حفظ التصميم'),
                                    backgroundColor: Colors.green,
                                  ),
                                );
                              }),
                        ],
                      ),
                    ),
                  ),
                  // تذييل القائمة
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      border: Border(
                        top: BorderSide(color: Colors.grey.shade200, width: 1),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.info_outline_rounded,
                            color: Colors.grey.shade600, size: 18),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            '${student.fullName} | #${student.id}',
                            style: TextStyle(
                                fontSize: 12, color: Colors.grey.shade600),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // =============================================
            // منطقة المعاينة
            // =============================================
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Center(
                  child: Container(
                    width: 850,
                    padding: const EdgeInsets.all(35),
                    decoration: BoxDecoration(
                        color: cardBgColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                      '🏫 أعدادية الحرية المهنية المسائية',
                                      style: TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                          color: primaryBlue)),
                                  const SizedBox(height: 8),
                                  Container(
                                      width: 200,
                                      height: 3,
                                      color: goldenColor),
                                ],
                              ),
                            ),
                            Container(
                              width: 80,
                              height: 90,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade50,
                                borderRadius: BorderRadius.circular(6),
                                border:
                                    Border.all(color: goldenColor, width: 1.5),
                                image: (student.imagePath != null &&
                                        student.imagePath!.isNotEmpty)
                                    ? DecorationImage(
                                        image:
                                            FileImage(File(student.imagePath!)),
                                        fit: BoxFit.cover)
                                    : null,
                              ),
                              child: (student.imagePath == null ||
                                      student.imagePath!.isEmpty)
                                  ? const Icon(Icons.person,
                                      color: Colors.grey, size: 40)
                                  : null,
                            ),
                          ],
                        ),
                        const SizedBox(height: 30),
                        _buildSectionTitle('البيانات الشخصية الأساسية',
                            primaryBlue, goldenColor),
                        const SizedBox(height: 15),
                        Row(
                          children: [
                            Expanded(
                                child: _buildInfoItem('الاسم الكامل',
                                    student.fullName, inputFieldBg)),
                            const SizedBox(width: 16),
                            Expanded(
                                child: _buildInfoItem('اسم الأم',
                                    student.motherName, inputFieldBg))
                          ],
                        ),
                        const SizedBox(height: 15),
                        Row(
                          children: [
                            Expanded(
                                child: _buildInfoItem(
                                    'تاريخ الميلاد', birthDate, inputFieldBg)),
                            const SizedBox(width: 16),
                            Expanded(
                                child: _buildInfoItem(
                                    'محل السكن',
                                    student.address ?? 'غير محدد',
                                    inputFieldBg))
                          ],
                        ),
                        const SizedBox(height: 25),
                        _buildSectionTitle(
                            'المعلومات الأكاديمية', primaryBlue, goldenColor),
                        const SizedBox(height: 15),
                        Row(
                          children: [
                            Expanded(
                                child: _buildInfoItem('القسم الفني',
                                    student.department, inputFieldBg)),
                            const SizedBox(width: 16),
                            Expanded(
                                child: _buildInfoItem(
                                    'الصف', student.grade, inputFieldBg))
                          ],
                        ),
                        const SizedBox(height: 15),
                        Row(
                          children: [
                            Expanded(
                                child: _buildInfoItem(
                                    'المدرسة السابقة',
                                    student.previousSchool ?? 'غير محدد',
                                    inputFieldBg)),
                            const SizedBox(width: 16),
                            Expanded(
                                child: _buildInfoItem(
                                    'المدرسة المستضيفة',
                                    student.hostSchool ?? 'غير محدد',
                                    inputFieldBg))
                          ],
                        ),
                        const SizedBox(height: 25),
                        _buildInfoItem('ملاحظات',
                            student.notes ?? 'لا توجد ملاحظات', inputFieldBg),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: Container(
          padding: const EdgeInsets.all(16),
          color: Colors.white,
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: goldenColor,
                      foregroundColor: primaryBlue,
                      minimumSize: const Size(double.infinity, 50)),
                  onPressed: _printCard,
                  icon: const Icon(Icons.print),
                  label: const Text('طباعة البطاقة',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: primaryBlue,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 50)),
                  onPressed: _openEditStudent,
                  icon: const Icon(Icons.edit),
                  label: const Text('تعديل البيانات',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, Color m, Color g) => Row(
        children: [
          Container(width: 4, height: 16, color: g),
          const SizedBox(width: 8),
          Text(title,
              style: TextStyle(
                  fontWeight: FontWeight.bold, color: m, fontSize: 15)),
        ],
      );

  Widget _buildInfoItem(String l, String v, Color bg) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l,
              style: const TextStyle(
                  fontSize: 11,
                  color: Colors.grey,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.grey.shade200)),
              child:
                  Text(v, style: const TextStyle(fontWeight: FontWeight.w500))),
        ],
      );

  Widget _buildActionCard({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withOpacity(0.15)),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                    fontWeight: FontWeight.w600, color: color, fontSize: 14),
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded,
                color: color.withOpacity(0.5), size: 14),
          ],
        ),
      ),
    );
  }
}
