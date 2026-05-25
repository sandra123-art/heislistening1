import 'package:flutter/material.dart';
import '../../app/constants/theme.dart';

class NotebookTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final int maxLines;
  final ValueChanged<String>? onChanged; // مضافة هنا للحفظ التلقائي

  const NotebookTextField({
    Key? key,
    required this.controller,
    required this.hintText,
    this.maxLines = 5,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.5),
        borderRadius: BorderRadius.circular(14),
      ),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        onChanged: onChanged, // ربط الحدث هنا
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.8),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: CampTheme.primaryBrown.withOpacity(0.35)),
          contentPadding: const EdgeInsets.all(16),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
        ),
      ),
    );
  }
}