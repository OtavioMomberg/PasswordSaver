import 'package:flutter/material.dart';

class InputText extends StatefulWidget {
  final String label;
  final TextEditingController controller;
  final Color color;
  final Color fontColor;
  const InputText(this.label, {required this.color, required this.fontColor, required this.controller, super.key});

  @override
  State<InputText> createState() => _InputTextState();
}

class _InputTextState extends State<InputText> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: widget.color,
      keyboardType: TextInputType.emailAddress,
      controller: widget.controller,
      decoration: InputDecoration(
        label: Text(
          widget.label,
          style: TextStyle(color: widget.color,)
        ),
        prefixIcon: Icon(
          Icons.email,
          color: widget.color,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: widget.color,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: widget.color,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: widget.color,
            width: 2,
          ),
        ),
      ),
      style: TextStyle(color: widget.fontColor),
    );
  }
}
