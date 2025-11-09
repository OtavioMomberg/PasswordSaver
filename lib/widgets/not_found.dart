import 'package:flutter/material.dart';

class NotFound extends StatelessWidget {
  final bool newTheme;
  const NotFound(this.newTheme, {super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height/2,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget> [
          Text(
            "Website not found",
            style: TextStyle(
              color: newTheme ? const Color(0xFF00BFA5) : const Color(0xFF2F80ED),
              fontSize: 25
            ),
          ),
          Icon(
            Icons.close, 
            color: newTheme ? const Color(0xFF00BFA5) : const Color(0xFF2F80ED),
            size: 80,
          ),
        ],
      ),
    );
  }
}