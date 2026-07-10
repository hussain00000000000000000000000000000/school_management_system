// lib/services/edit_student_info.dart

import 'package:flutter/material.dart';
import 'package:drift/drift.dart' as drift;
import '../data/database.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import 'package:flutter/services.dart'; // مستورد من أجل نظام تصفية الأرقام

class EditStudentInfoScreen extends StatefulWidget {
  final Student student;
  final VoidCallback onSaved;

  const EditStudentInfoScreen({
    super.key,
    required this.student,
    required this.onSaved,
  });

  @override
  State<EditStudentInfoScreen> createState() => _EditStudentInfoScreenState();
}

class _EditStudentInfoScreenState extends State<EditStudentInfoScreen> {
  late TextEditingController _fullNameController;
  late TextEditingController _motherNameController;
  late TextEditingController _phoneController;
  late TextEditingController _addressController;
  late TextEditingController _previousSchoolController;
  late TextEditingController _hostSchoolController;
  late TextEditingController _notesController;

  String? _imagePath;
  bool _isLoading = false;
  bool _isImageLoading = false;

  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _fullNameController = TextEditingController(text: widget.student.fullName);
    _motherNameController =
        TextEditingController(text: widget.student.motherName);
    _phoneController = TextEditingController(text: widget.student.phone);
    _addressController =
        TextEditingController(text: widget.student.address ?? '');
    _previousSchoolController =
        TextEditingController(text: widget.student.previousSchool ?? '');
    _hostSchoolController =
        TextEditingController(text: widget.student.hostSchool ?? '');
    _notesController = TextEditingController(text: widget.student.notes ?? '');
    _imagePath = widget.student.imagePath;
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _motherNameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _previousSchoolController.dispose();
    _hostSchoolController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<String?> _saveImageLocally(String? imagePath, int studentId) async {
    if (imagePath == null || imagePath.isEmpty) return null;

    try {
      final File imageFile = File(imagePath);
      if (!await imageFile.exists()) return null;

      final appDir = await getApplicationDocumentsDirectory();
      final studentDir = Directory('${appDir.path}/students');
      if (!await studentDir.exists()) {
        await studentDir.create(recursive: true);
      }

      final extension = path.extension(imagePath);
      final newPath =
          '${studentDir.path}/student_${studentId}_${DateTime.now().millisecondsSinceEpoch}$extension';

      await imageFile.copy(newPath);
      return newPath;
    } catch (e) {
      print('خطأ في حفظ الصورة: $e');
      return null;
    }
  }

  Future<void> _showImagePickerOptions() async {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Column(
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'اختر مصدر الصورة',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Divider(),
                  ListTile(
                    leading: Icon(Icons.photo_library, color: Colors.blue[700]),
                    title: const Text('اختيار من المعرض'),
                    onTap: () {
                      Navigator.pop(context);
                      _pickImageFromGallery();
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.camera_alt, color: Colors.green[700]),
                    title: const Text('التقاط صورة'),
                    onTap: () {
                      Navigator.pop(context);
                      _pickImageFromCamera();
                    },
                  ),
                  if (_imagePath != null && _imagePath!.isNotEmpty)
                    ListTile(
                      leading: Icon(Icons.delete, color: Colors.red[700]),
                      title: const Text('حذف الصورة'),
                      onTap: () {
                        Navigator.pop(context);
                        _removeImage();
                      },
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImageFromGallery() async {
    setState(() => _isImageLoading = true);
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 400,
        maxHeight: 400,
        imageQuality: 80,
      );
      if (image != null) {
        setState(() {
          _imagePath = image.path;
        });
      }
    } catch (e) {
      print(e);
    } finally {
      setState(() => _isImageLoading = false);
    }
  }

  Future<void> _pickImageFromCamera() async {
    setState(() => _isImageLoading = true);
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 400,
        maxHeight: 400,
        imageQuality: 80,
      );
      if (image != null) {
        setState(() {
          _imagePath = image.path;
        });
      }
    } catch (e) {
      print(e);
    } finally {
      setState(() => _isImageLoading = false);
    }
  }

  Future<void> _removeImage() async {
    setState(() {
      _imagePath = null;
    });
  }

  Future<void> _saveStudent() async {
    if (_fullNameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('⚠️ الرجاء إدخال الاسم الكامل'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);
    try {
      String? savedImagePath;
      if (_imagePath != null && _imagePath!.isNotEmpty) {
        savedImagePath = await _saveImageLocally(_imagePath, widget.student.id);
      }

      await database.updateStudent(
        widget.student.id,
        StudentsCompanion(
          fullName: drift.Value(_fullNameController.text.trim()),
          motherName: drift.Value(_motherNameController.text.trim()),
          phone: drift.Value(_phoneController.text.trim()),
          address: drift.Value(_addressController.text.trim()),
          previousSchool: drift.Value(_previousSchoolController.text.trim()),
          hostSchool: drift.Value(_hostSchoolController.text.trim()),
          notes: drift.Value(_notesController.text.trim()),
          imagePath: savedImagePath != null
              ? drift.Value(savedImagePath)
              : const drift.Value.absent(),
        ),
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('✅ تم تحديث بيانات الطالب بنجاح'),
            backgroundColor: Colors.green,
          ),
        );
        widget.onSaved();
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❌ حدث خطأ أثناء التحديث: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F7FA),
        appBar: AppBar(
          title: const Text(
            '✏️ تعديل معلومات الطالب',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 17,
            ),
          ),
          backgroundColor: const Color(0xFF1B2E85),
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),
        body: Center(
          // التوسيط ومنع التمدد الكارثي
          child: Container(
            constraints: const BoxConstraints(maxWidth: 800),
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // بطاقة الصورة التفصيلية
                _buildImageCard(),
                const SizedBox(height: 16),
                // صندوق مدخلات البيانات المنظم في عمودين
                Expanded(
                  child: _buildInfoCard(),
                ),
                const SizedBox(height: 16),
                // أزرار التحكم السفلي
                _buildSaveButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImageCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: _isImageLoading ? null : _showImagePickerOptions,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFFC9A84C),
                      width: 2.5,
                    ),
                    image: _imagePath != null && _imagePath!.isNotEmpty
                        ? DecorationImage(
                            image: FileImage(File(_imagePath!)),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: _imagePath == null || _imagePath!.isEmpty
                      ? Icon(
                          Icons.person_outline_rounded,
                          color: Colors.grey[400],
                          size: 32,
                        )
                      : null,
                ),
                if (_isImageLoading)
                  Container(
                    width: 70,
                    height: 70,
                    decoration: const BoxDecoration(
                      color: Colors.black45,
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      ),
                    ),
                  ),
                Positioned(
                  bottom: 2,
                  left: 2,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Color(0xFFC9A84C),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      _imagePath != null && _imagePath!.isNotEmpty
                          ? Icons.edit
                          : Icons.add_a_photo,
                      color: const Color(0xFF1B2E85),
                      size: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.student.fullName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1B2E85),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    TextButton.icon(
                      onPressed: _showImagePickerOptions,
                      icon: const Icon(Icons.photo_size_select_actual_outlined,
                          size: 14),
                      label: Text(_imagePath != null && _imagePath!.isNotEmpty
                          ? 'تغيير الصورة'
                          : 'تحديث صورة الطالب'),
                      style: TextButton.styleFrom(
                        foregroundColor: const Color(0xFF1B2E85),
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                    ),
                    if (_imagePath != null && _imagePath!.isNotEmpty) ...[
                      const SizedBox(width: 8),
                      TextButton.icon(
                        onPressed: _removeImage,
                        icon: const Icon(Icons.delete_outline, size: 14),
                        label: const Text('إزالة'),
                        style: TextButton.styleFrom(
                            foregroundColor: Colors.red.shade700),
                      ),
                    ]
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(width: 3, height: 16, color: const Color(0xFFC9A84C)),
                const SizedBox(width: 8),
                const Text(
                  'استمارة تدقيق البيانات الشخصية والأكاديمية',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1B2E85),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // سطر 1: الاسم الكامل + اسم الأم
            Row(
              children: [
                Expanded(
                  child: _buildTextField(
                    controller: _fullNameController,
                    label: 'الاسم الرباعي الكامل للطالب',
                    icon: Icons.person_outline_rounded,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildTextField(
                    controller: _motherNameController,
                    label: 'اسم الأم الثلاثي',
                    icon: Icons.female_outlined,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // سطر 2: رقم الهاتف + العنوان
            Row(
              children: [
                Expanded(
                  child: _buildTextField(
                    controller: _phoneController,
                    label: 'رقم هاتف ولي الأمر للتواصل',
                    icon: Icons.phone_android_outlined,
                    keyboardType: TextInputType.phone,
                    // منع إدخال أي شيء غير الأرقام
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildTextField(
                    controller: _addressController,
                    label: 'محل السكن / العنوان الحالي التفصيلي',
                    icon: Icons.location_on_outlined,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // سطر 3: المدرسة السابقة + المدرسة المستضيفة
            Row(
              children: [
                Expanded(
                  child: _buildTextField(
                    controller: _previousSchoolController,
                    label: 'المدرسة السابقة المتخرج منها',
                    icon: Icons.history_edu_outlined,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildTextField(
                    controller: _hostSchoolController,
                    label: 'المدرسة المستضيفة (إن وجدت)',
                    icon: Icons.domain_outlined,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // سطر 4 منفرد: الملاحظات (لأنه يأخذ أسطر متعددة)
            _buildTextField(
              controller: _notesController,
              label: 'ملاحظات إدارية عامة حول حالة الطالب',
              icon: Icons.sticky_note_2_outlined,
              maxLines: 3,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: _isLoading ? null : _saveStudent,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFC9A84C),
          foregroundColor: const Color(0xFF1B2E85),
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: _isLoading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  color: Color(0xFF1B2E85),
                  strokeWidth: 2.5,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.check_circle_outline_rounded, size: 20),
                  SizedBox(width: 8),
                  Text(
                    'اعتماد وحفظ البيانات المعدلة',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    int maxLines = 1,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF1B2E85),
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          inputFormatters: inputFormatters,
          style: const TextStyle(fontSize: 14, color: Colors.black87),
          decoration: InputDecoration(
            prefixIcon: Icon(
              icon,
              color: const Color(0xFFC9A84C),
              size: 18,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide:
                  const BorderSide(color: Color(0xFFC9A84C), width: 1.8),
            ),
            filled: true,
            fillColor: const Color(0xFFFAFAFA),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          ),
        ),
      ],
    );
  }
}
