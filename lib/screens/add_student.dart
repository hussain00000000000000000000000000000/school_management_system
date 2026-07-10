import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../data/database.dart';
import 'package:drift/drift.dart' as drift;

class AddStudentScreen extends StatefulWidget {
  const AddStudentScreen({super.key});

  @override
  State<AddStudentScreen> createState() => _AddStudentScreenState();
}

class _AddStudentScreenState extends State<AddStudentScreen> {
  // ============================================================
  // المتحكمات (Controllers)
  // ============================================================
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _motherNameController = TextEditingController();
  final TextEditingController _birthDateController = TextEditingController();
  final TextEditingController _gradeController = TextEditingController();
  final TextEditingController _previousSchoolController =
      TextEditingController();
  final TextEditingController _hostSchoolController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  String? _selectedDepartment = 'شبكات الحاسوب';
  File? _studentImage;
  bool _isLoading = false;
  DateTime? _selectedDate;

  final List<String> _departments = ['شبكات الحاسوب', 'ميكانيك', 'الكهرباء'];

  // ============================================================
  // الدوال والمنطق الداخلي
  // ============================================================
  Future<void> _pickImage(ImageSource source) async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
          source: source, maxWidth: 500, maxHeight: 500, imageQuality: 80);
      if (image != null) {
        setState(() => _studentImage = File(image.path));
      }
    } catch (e) {
      _showSnackBar('حدث خطأ أثناء اختيار الصورة', Colors.red);
    }
  }

  void _showImagePickerOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('اختر مصدر الصورة',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildImageOption(Icons.photo_library, 'المعرض', Colors.blue,
                    () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery);
                }),
                _buildImageOption(Icons.camera_alt, 'الكاميرا', Colors.green,
                    () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera);
                }),
                _buildImageOption(Icons.close, 'إلغاء', Colors.red,
                    () => Navigator.pop(context)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageOption(
      IconData icon, String label, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Column(
        children: [
          Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                  color: color.withOpacity(0.1), shape: BoxShape.circle),
              child: Icon(icon, color: color, size: 24)),
          const SizedBox(height: 6),
          Text(label,
              style: TextStyle(
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w500,
                  fontSize: 13)),
        ],
      ),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 18)),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
        _birthDateController.text =
            '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
      });
    }
  }

  void _showSnackBar(String text, Color color) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(text), backgroundColor: color));
  }

  void _resetForm() {
    _formKey.currentState!.reset();
    _nameController.clear();
    _motherNameController.clear();
    _birthDateController.clear();
    _gradeController.clear();
    _previousSchoolController.clear();
    _hostSchoolController.clear();
    _phoneController.clear();
    _addressController.clear();
    _notesController.clear();
    setState(() {
      _selectedDate = null;
      _studentImage = null;
      _selectedDepartment = 'شبكات الحاسوب';
    });
  }

  Future<String> _saveImage(File image) async {
    final Directory appDir = await getApplicationDocumentsDirectory();
    final String fileName =
        'student_${DateTime.now().millisecondsSinceEpoch}.jpg';
    final File savedImage = await image.copy('${appDir.path}/$fileName');
    return savedImage.path;
  }

  Future<void> _saveStudent() async {
    if (!_formKey.currentState!.validate()) return;
    if (_studentImage == null) {
      _showSnackBar('يرجى إضافة صورة للطالب', Colors.orange);
      return;
    }
    if (_selectedDate == null) {
      _showSnackBar('يرجى اختيار تاريخ الميلاد', Colors.orange);
      return;
    }

    setState(() => _isLoading = true);
    try {
      final String imagePath = await _saveImage(_studentImage!);
      await database.insertStudent(
        StudentsCompanion.insert(
          fullName: _nameController.text.trim(),
          motherName: _motherNameController.text.trim(),
          birthDate: _selectedDate!,
          department: _selectedDepartment!,
          grade: _gradeController.text.trim(),
          previousSchool: _previousSchoolController.text.trim(),
          hostSchool: _hostSchoolController.text.trim(),
          phone: _phoneController.text.trim(),
          address: _addressController.text.trim(),
          imagePath: imagePath,
          notes: drift.Value<String?>(_notesController.text.trim().isEmpty
              ? null
              : _notesController.text.trim()),
        ),
      );
      _showSnackBar('تم تسجيل الطالب بنجاح!', Colors.green);
      _resetForm();
    } catch (e) {
      _showSnackBar('حدث خطأ أثناء التسجيل', Colors.red);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  // ============================================================
  // الديكور والتحسينات البصرية
  // ============================================================
  InputDecoration _inputDecoration(
      {required String label,
      required IconData icon,
      String? hint,
      Widget? suffixIcon}) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: Icon(icon, color: const Color(0xFF1A237E), size: 20),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: Colors.grey[50],
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!)),
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!)),
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF1A237E), width: 1.5)),
    );
  }

  Widget _buildSectionHeader(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16, top: 4),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF1A237E), size: 22),
          const SizedBox(width: 8),
          Text(title,
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1A237E))),
        ],
      ),
    );
  }

  // ============================================================
  // بناء الشاشة الرئيسية الموزعة بالتساوي بواسطة الـ Stack
  // ============================================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        title: const Text('تسجيل طالب جديد',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1A237E),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        toolbarHeight: 52,
      ),
      body: SafeArea(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 1200, maxHeight: 660),
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 24,
                    offset: const Offset(0, 4))
              ],
            ),
            child: Form(
              key: _formKey,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  // حساب العرض المتاح لكل عمود بدقة مع ترك مساحة للفاصل الرأسي
                  double columnWidth = (constraints.maxWidth - 48) / 2;

                  return Stack(
                    children: [
                      // --------------------------------------------------------
                      // مثبت مجبراً على اليمين: البيانات الشخصية والأكاديمية والصورة
                      // --------------------------------------------------------
                      Positioned(
                        right: 0,
                        top: 0,
                        bottom: 0,
                        width: columnWidth,
                        child: Directionality(
                          textDirection: TextDirection.rtl,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildSectionHeader(Icons.person_outline,
                                  'البيانات الشخصية والأكاديمية للطالب'),
                              Row(
                                children: [
                                  Stack(
                                    children: [
                                      CircleAvatar(
                                        radius: 42,
                                        backgroundColor: const Color(0xFF1A237E)
                                            .withOpacity(0.08),
                                        backgroundImage: _studentImage != null
                                            ? FileImage(_studentImage!)
                                            : null,
                                        child: _studentImage == null
                                            ? const Icon(Icons.person,
                                                size: 44,
                                                color: Color(0xFF1A237E))
                                            : null,
                                      ),
                                      Positioned(
                                        bottom: 2,
                                        right: 2,
                                        child: CircleAvatar(
                                          radius: 14,
                                          backgroundColor:
                                              const Color(0xFF1A237E),
                                          child: IconButton(
                                            icon: const Icon(Icons.camera_alt,
                                                color: Colors.white, size: 13),
                                            onPressed: _showImagePickerOptions,
                                            padding: EdgeInsets.zero,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(width: 18),
                                  Expanded(
                                    child: Text(
                                      'الرجاء إرفاق صورة واضحة ومعتمدة لغرض إكمال متطلبات التسجيل وإصدار الباج الدراسي الذكي لاحقاً.',
                                      style: TextStyle(
                                          fontSize: 13,
                                          color: Colors.grey[600],
                                          height: 1.4),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              TextFormField(
                                controller: _nameController,
                                decoration: _inputDecoration(
                                    label: 'اسم الطالب الرباعي',
                                    icon: Icons.person,
                                    hint:
                                        'أدخل الاسم الكامل كما هو في المستمسكات الرسمية'),
                                validator: (value) =>
                                    (value == null || value.isEmpty)
                                        ? 'الاسم مطلوب الرسمي'
                                        : null,
                              ),
                              const SizedBox(height: 14),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      controller: _motherNameController,
                                      decoration: _inputDecoration(
                                          label: 'اسم الأم الثلاثي',
                                          icon: Icons.female),
                                      validator: (value) =>
                                          (value == null || value.isEmpty)
                                              ? 'اسم الأم مطلوب'
                                              : null,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: TextFormField(
                                      controller: _birthDateController,
                                      readOnly: true,
                                      decoration: _inputDecoration(
                                        label: 'تاريخ الميلاد',
                                        icon: Icons.calendar_today,
                                        suffixIcon: IconButton(
                                          icon: const Icon(Icons.calendar_month,
                                              color: Color(0xFF1A237E),
                                              size: 20),
                                          onPressed: () => _selectDate(context),
                                          padding: EdgeInsets.zero,
                                        ),
                                      ),
                                      validator: (value) =>
                                          (value == null || value.isEmpty)
                                              ? 'التاريخ مطلوب'
                                              : null,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              Row(
                                children: [
                                  Expanded(
                                    child: DropdownButtonFormField<String>(
                                      value: _selectedDepartment,
                                      decoration: _inputDecoration(
                                          label: 'القسم المهني',
                                          icon: Icons.category_outlined),
                                      items: _departments
                                          .map((String d) => DropdownMenuItem(
                                              value: d,
                                              child: Text(d,
                                                  style: const TextStyle(
                                                      fontSize: 14))))
                                          .toList(),
                                      onChanged: (val) => setState(
                                          () => _selectedDepartment = val),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: TextFormField(
                                      controller: _gradeController,
                                      decoration: _inputDecoration(
                                          label: 'الصف الدراسي',
                                          icon: Icons.grade_outlined,
                                          hint: 'مثال: الأول، الثاني...'),
                                      validator: (value) =>
                                          (value == null || value.isEmpty)
                                              ? 'الصف مطلوب'
                                              : null,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),

                      // --------------------------------------------------------
                      // الخط الفاصل بالمنتصف تماماً
                      // --------------------------------------------------------
                      Positioned(
                        right: columnWidth + 23,
                        top: 0,
                        bottom: 0,
                        width: 1,
                        child: VerticalDivider(
                            color: Colors.grey[200], width: 1, thickness: 1),
                      ),

                      // --------------------------------------------------------
                      // مثبت مجبراً على اليسار: بيانات المدرسة السابقة والتواصل والملاحظات والأزرار
                      // --------------------------------------------------------
                      Positioned(
                        left: 0,
                        top: 0,
                        bottom: 0,
                        width: columnWidth,
                        child: Directionality(
                          textDirection: TextDirection.rtl,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildSectionHeader(Icons.school_outlined,
                                  'بيانات المدرسة السابقة ومعلومات السكن'),

                              Row(
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      controller: _previousSchoolController,
                                      decoration: _inputDecoration(
                                          label: 'المدرسة السابقة للوافد',
                                          icon: Icons.school),
                                      validator: (value) =>
                                          (value == null || value.isEmpty)
                                              ? 'المدرسة السابقة مطلوبة'
                                              : null,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: TextFormField(
                                      controller: _hostSchoolController,
                                      decoration: _inputDecoration(
                                          label: 'المدرسة المستضيفة (إن وجدت)',
                                          icon: Icons.gite_outlined),
                                      validator: (value) =>
                                          (value == null || value.isEmpty)
                                              ? 'بيان الاستضافة مطلوب'
                                              : null,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),

                              Row(
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      controller: _phoneController,
                                      decoration: _inputDecoration(
                                          label: 'رقم هاتف ولي الأمر',
                                          icon: Icons.phone_android_outlined,
                                          hint: '07xxxxxxxx'),
                                      keyboardType: TextInputType.phone,
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly,
                                        LengthLimitingTextInputFormatter(11)
                                      ],
                                      validator: (value) => (value == null ||
                                              value.isEmpty ||
                                              value.length < 10)
                                          ? 'رقم الهاتف غير صحيح'
                                          : null,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: TextFormField(
                                      controller: _addressController,
                                      decoration: _inputDecoration(
                                          label: 'العنوان الحالي للسكن',
                                          icon: Icons.location_on_outlined,
                                          hint: 'المحافظة / الحي'),
                                      validator: (value) =>
                                          (value == null || value.isEmpty)
                                              ? 'العنوان مطلوب'
                                              : null,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),

                              TextFormField(
                                controller: _notesController,
                                decoration: _inputDecoration(
                                    label: 'ملاحظات إدارية عامة',
                                    icon: Icons.edit_note_outlined),
                                maxLines: 2,
                                minLines: 2,
                              ),

                              const Spacer(),

                              // صف أزرار التحكم والعمليات
                              Row(
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: ElevatedButton(
                                      onPressed:
                                          _isLoading ? null : _saveStudent,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            const Color(0xFF1A237E),
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 16),
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(12)),
                                        minimumSize:
                                            const Size(double.infinity, 50),
                                      ),
                                      child: _isLoading
                                          ? const SizedBox(
                                              height: 20,
                                              width: 20,
                                              child: CircularProgressIndicator(
                                                  strokeWidth: 2,
                                                  color: Colors.white))
                                          : const Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                    Icons
                                                        .person_add_alt_1_outlined,
                                                    color: Colors.white,
                                                    size: 20),
                                                SizedBox(width: 8),
                                                Text('إتمام تسجيل الطالب',
                                                    style: TextStyle(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.white)),
                                              ],
                                            ),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    flex: 1,
                                    child: OutlinedButton(
                                      onPressed: _isLoading ? null : _resetForm,
                                      style: OutlinedButton.styleFrom(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 16),
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(12)),
                                        side: BorderSide(
                                            color: Colors.grey[300]!,
                                            width: 1.5),
                                        minimumSize:
                                            const Size(double.infinity, 50),
                                      ),
                                      child: Text('إلغاء وتفريغ',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.grey[600])),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
