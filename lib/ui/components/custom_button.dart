import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  String buttonText;
  VoidCallback onSave;
  CustomButton({required this.buttonText, required this.onSave, super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(),
      onPressed: onSave,
      child: Center(child: Text(buttonText)),
    );
  }
}
