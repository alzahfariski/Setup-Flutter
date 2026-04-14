import 'package:flutter/material.dart';

import '../config/app_colors.dart';

class CustomDropdownButton extends StatelessWidget {
  final List<DropdownMenuItem<String>> items;
  final ValueChanged<String?>? onChanged;
  final IconData prefixIcon;
  final Color prefixIconColor;
  final String initialValue;
  final String title;

  const CustomDropdownButton({
    super.key,
    required this.initialValue,
    required this.items,
    this.onChanged,
    required this.prefixIcon,
    this.prefixIconColor = AppColors.primary500,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField(
          initialValue: initialValue,
          items: items,
          onChanged: onChanged,
          decoration: InputDecoration(
            prefixIcon: Icon(prefixIcon, color: prefixIconColor),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            // Border saat normal
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppColors.border),
            ),
            // Border saat diklik (Focus)
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppColors.primary500, width: 1.5),
            ),
            // Border saat error validasi
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.red, width: 1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.red, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
