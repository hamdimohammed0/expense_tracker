import 'package:flutter/material.dart';

class SaveExpenseButton extends StatelessWidget {
  final bool isSaving;
  final bool isEditing;
  final VoidCallback onPressed;

  const SaveExpenseButton({
    super.key,
    required this.isSaving,
    required this.isEditing,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isSaving ? null : onPressed,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        textStyle: const TextStyle(fontSize: 16),
      ),
      child: Text(
        isSaving
            ? 'جاري الحفظ...'
            : isEditing
            ? 'تعديل المصروف'
            : 'حفظ المصروف',
      ),
    );
  }
}
