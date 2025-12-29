import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final String label;
  final IconData icon;
  final bool isObSecure;
  final Function(String)? onChanged;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final Iterable<String>? autofillHints;
  final TextInputAction? textInputAction;

  const CustomTextField({
    super.key,
    required this.hintText,
    this.controller,
    required this.label,
    required this.icon,
    this.isObSecure = false,
    this.onChanged,
    this.keyboardType,
    this.validator,
    this.autofillHints,
    this.textInputAction,
  });

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return TextFormField(
      style: TextStyle(
        height: 0.5,
        // color: isDark ? Colors.black : Colors.white,
      ),
      controller: controller,
      keyboardType: keyboardType,
      onChanged: onChanged,
      obscureText: isObSecure,
      autofillHints: autofillHints,
      textInputAction: textInputAction,
      maxLines: (!isObSecure && label == "Description") ? 3 : 1,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: validator,
      decoration: InputDecoration(
        labelStyle: TextStyle(color: isDark ? Colors.black : Colors.black26),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.blueAccent),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
          borderRadius: BorderRadius.circular(10),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.red),
          borderRadius: BorderRadius.circular(10),
        ),
        labelText: label,
        hintText: hintText,
        prefixIcon: Icon(icon, color: Colors.grey),
      ),
    );
  }
}
