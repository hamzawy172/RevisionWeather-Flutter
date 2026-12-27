import 'package:flutter/material.dart';

class CustomField extends StatelessWidget {
  CustomField({
    super.key,
    required this.controller,
    required this.validator,
    required this.label,
    required this.prefixIcon,
    this.suffixIcon,
  });
  String label;
  TextEditingController controller;
  String? Function(String?)? validator;
  Icon prefixIcon;
  Icon? suffixIcon;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      decoration: InputDecoration(
        label: Text(label),
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(25)),
      ),
    );
  }
}
