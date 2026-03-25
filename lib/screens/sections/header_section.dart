import 'package:flutter/material.dart';
import 'package:working_with_currencies/constants/constants.dart';

class HeaderSection extends StatelessWidget {
  final String title;
  const HeaderSection({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: kMainThemeBoxDecoration,
      child: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Text(title, style: kMainThemeTextStyle),
      ),
    );
  }
}
