import 'package:flutter/material.dart';
import 'package:working_with_currencies/constants/constants.dart';

class ReusableBtn extends StatelessWidget {
  final String title;
  final VoidCallback onPressed;

  const ReusableBtn({
    super.key,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: fMainThemeButtonStyle,
        onPressed: onPressed,
        child: Text(title, style: TextStyle(color: Colors.white),),
    );
  }
}
