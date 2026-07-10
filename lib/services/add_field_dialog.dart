// lib/services/add_field_dialog.dart

import 'package:flutter/material.dart';

class AddFieldDialog extends StatefulWidget {
  final VoidCallback onFieldAdded;

  const AddFieldDialog({super.key, required this.onFieldAdded});

  @override
  State<AddFieldDialog> createState() => _AddFieldDialogState();
}

class _AddFieldDialogState extends State<AddFieldDialog> {
  final TextEditingController _fieldNameController = TextEditingController();
  final TextEditingController _fieldLabelController = TextEditingController();
  String _selectedType = 'نص';
  bool _isLoading = false;

  final List<String> _fieldTypes = ['نص', 'رقم', 'تاريخ', 'صورة'];

  Future<void> _addField() async {
    if (_fieldNameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('الرجاء إدخال اسم الحقل'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);
    try {
      await Future.delayed(const Duration(seconds: 1));

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('✅ تم إضافة الحقل الجديد بنجاح'),
            backgroundColor: Colors.green,
          ),
        );
        widget.onFieldAdded();
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❌ حدث خطأ: $e'),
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
    return AlertDialog(
      title: const Text(
        '➕ إضافة حقل جديد',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Color(0xFF1B2E85),
        ),
      ),
      content: SizedBox(
        width: 400,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _fieldNameController,
              decoration: const InputDecoration(
                labelText: 'اسم الحقل (للقاعدة)',
                hintText: 'مثال: father_name',
                prefixIcon: Icon(Icons.code),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _fieldLabelController,
              decoration: const InputDecoration(
                labelText: 'التسمية (للشاشة)',
                hintText: 'مثال: اسم الأب',
                prefixIcon: Icon(Icons.label),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _selectedType,
              items: _fieldTypes.map((type) {
                return DropdownMenuItem<String>(
                  value: type,
                  child: Text(type),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) setState(() => _selectedType = value);
              },
              decoration: const InputDecoration(
                labelText: 'نوع الحقل',
                prefixIcon: Icon(Icons.data_usage),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isLoading ? null : () => Navigator.pop(context),
          child: const Text('إلغاء'),
        ),
        ElevatedButton(
          onPressed: _isLoading ? null : _addField,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFC9A84C),
            foregroundColor: const Color(0xFF1B2E85),
          ),
          child: _isLoading
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Color(0xFF1B2E85),
                  ),
                )
              : const Text('إضافة'),
        ),
      ],
    );
  }
}
