import 'package:flutter/material.dart';

class Button extends StatelessWidget {
  final void Function() onPressed;
  final String nome;
  final Color color;
  final Color fontColor; 
  const Button(this.nome, {required this.color, required this.fontColor , required this.onPressed, super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed, 
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12)
        ),
      ),
      child: Text(nome, style: TextStyle(color: fontColor, fontSize: 20)),
    );
  }
}