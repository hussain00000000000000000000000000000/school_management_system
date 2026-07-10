import 'package:flutter/material.dart';
import 'package:drift/drift.dart' as drift;
import 'dart:io';
import '../data/database.dart';
import 'add_student.dart';
import 'student_details_sheet.dart'; // استيراد ملف تفاصيل الطالب الجديد

class StudentsListScreen extends StatefulWidget {
  const StudentsListScreen({super.key});

  @override
  State<StudentsListScreen> createState() => _StudentsListScreenState();
}

class _StudentsListScreenState extends State<StudentsListScreen> {
  // ============================================================
  // المتغيرات والألوان الأساسية المحدثة
  // ============================================================
  List<Student> _students = [];
  List<Student> _filteredStudents = [];
  bool _isLoading = true;
  String _searchQuery = '';
  String? _selectedDepartment = 'الكل';
  final TextEditingController _searchController = TextEditingController();

  static const Color primaryColor =
      Color.fromARGB(255, 8, 48, 134); // أزرق ملكي حيوي
  static const Color backgroundColor = Color(0xFFF8FAFC); // خلفية مريحة ونظيفة
  static const Color cardBorderColor = Color(0xFFE2E8F0);

  final List<String> _departments = [
    'الكل',
    'شبكات الحاسوب',
    'ميكانيك',
    'الكهرباء',
  ];

  // ============================================================
  // تحميل البيانات والفلترة
  // ============================================================
  Future<void> _loadStudents() async {
    if (!mounted) return;
    setState(() => _isLoading = true);
    try {
      final students = await database.getAllStudents();
      if (mounted) {
        setState(() {
          _students = students;
          _filteredStudents = students;
          _isLoading = false;
        });
        _filterStudents();
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('حدث خطأ في تحميل البيانات: $e'),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    }
  }

  void _filterStudents() {
    if (!mounted) return;
    setState(() {
      _filteredStudents = _students.where((student) {
        if (_selectedDepartment != 'الكل' &&
            student.department != _selectedDepartment) {
          return false;
        }
        if (_searchQuery.isNotEmpty) {
          return student.fullName
              .toLowerCase()
              .contains(_searchQuery.toLowerCase());
        }
        return true;
      }).toList();
    });
  }

  Future<void> _deleteStudent(int id) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تأكيد الحذف'),
        content: const Text('هل أنت متأكد من حذف هذا الطالب نهائياً؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('حذف'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      try {
        await database.deleteStudent(id);
        await _loadStudents();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('تم حذف الطالب بنجاح'),
              backgroundColor: Colors.green,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('حدث خطأ أثناء الحذف: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _loadStudents();
    _searchController.addListener(() {
      if (mounted) {
        setState(() {
          _searchQuery = _searchController.text;
        });
        _filterStudents();
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // ============================================================
  // بناء الواجهة الرئيسية
  // ============================================================
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: backgroundColor,
        appBar: AppBar(
          title: const Text(
            'سجل الطلاب المرجعي',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          actions: [
            IconButton(
              onPressed: _loadStudents,
              icon: const Icon(Icons.refresh_rounded),
              tooltip: 'تحديث القائمة',
            ),
          ],
        ),
        body: Column(
          children: [
            // شريط البحث والفلترة
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  TextField(
                    controller: _searchController,
                    textDirection: TextDirection.rtl,
                    style: const TextStyle(fontSize: 15),
                    decoration: InputDecoration(
                      hintText: 'بحث سريع باسم الطالب...',
                      hintStyle:
                          TextStyle(color: Colors.grey[400], fontSize: 14),
                      prefixIcon: const Icon(Icons.search_rounded,
                          color: primaryColor, size: 22),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.close_rounded,
                                  color: Colors.grey, size: 18),
                              onPressed: () => _searchController.clear(),
                            )
                          : null,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: const Color(0xFFF1F5F9),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 36,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _departments.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final dept = _departments[index];
                        final isSelected = _selectedDepartment == dept;
                        return ChoiceChip(
                          label: Text(
                            dept,
                            style: TextStyle(
                              fontSize: 13,
                              color: isSelected
                                  ? Colors.white
                                  : const Color(0xFF64748B),
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.w500,
                            ),
                          ),
                          selected: isSelected,
                          onSelected: (selected) {
                            if (selected) {
                              setState(() {
                                _selectedDepartment = dept;
                                _filterStudents();
                              });
                            }
                          },
                          selectedColor: primaryColor,
                          backgroundColor: const Color(0xFFF1F5F9),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide.none,
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            // شريط الإحصائيات
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'الطلاب المدرجون: ${_filteredStudents.length}',
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF475569)),
                  ),
                ],
              ),
            ),
            // قائمة عرض الطلاب
            Expanded(
              child: _isLoading
                  ? const Center(
                      child: CircularProgressIndicator(color: primaryColor))
                  : _filteredStudents.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.folder_open_rounded,
                                  size: 60, color: Colors.grey[300]),
                              const SizedBox(height: 12),
                              Text(
                                'لا توجد سجلات مطابقة',
                                style: TextStyle(
                                    fontSize: 15,
                                    color: Colors.grey[600],
                                    fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: _filteredStudents.length,
                          itemBuilder: (context, index) {
                            return _buildStudentCard(_filteredStudents[index]);
                          },
                        ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () async {
            final result = await Navigator.pushNamed(context, '/add_student');
            if (result == true) _loadStudents();
          },
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          elevation: 2,
          icon: const Icon(Icons.add_rounded, size: 22),
          label: const Text('إضافة طالب جديد',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        ),
      ),
    );
  }

  // ============================================================
  // بطاقة الطالب في القائمة الرئيسية
  // ============================================================
  Widget _buildStudentCard(Student student) {
    Color departmentColor = const Color(0xFF64748B);
    switch (student.department) {
      case 'شبكات الحاسوب':
        departmentColor = const Color(0xFF0284C7);
        break;
      case 'ميكانيك':
        departmentColor = const Color(0xFF16A34A);
        break;
      case 'الكهرباء':
        departmentColor = const Color(0xFFEA580C);
        break;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: cardBorderColor, width: 1),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => _showStudentDetails(student),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(10),
                  image:
                      student.imagePath != null && student.imagePath!.isNotEmpty
                          ? DecorationImage(
                              image: FileImage(File(student.imagePath!)),
                              fit: BoxFit.cover)
                          : null,
                ),
                child: student.imagePath == null || student.imagePath!.isEmpty
                    ? Icon(Icons.person_outline_rounded,
                        color: Colors.grey[400], size: 28)
                    : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      student.fullName,
                      style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1E293B)),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: departmentColor.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            student.department,
                            style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: departmentColor),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          student.grade,
                          style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[500],
                              fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => _showStudentDetails(student),
                icon: const Icon(Icons.keyboard_arrow_left_rounded,
                    color: Colors.grey, size: 24),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================
  // استدعاء بطاقة تفاصيل الطالب الخارجية المنفصلة
  // ============================================================
  void _showStudentDetails(Student student) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StudentDetailsSheet(
        student: student,
        onDelete: (id) => _deleteStudent(id),
        onRefresh: () => _loadStudents(),
      ),
    );
  }
}
