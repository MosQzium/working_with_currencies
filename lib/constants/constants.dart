import 'package:flutter/material.dart';

const kMainThemeBoxDecoration = BoxDecoration(
  boxShadow: [
    BoxShadow(
      offset: Offset(3.0, 4.0),
      color: Colors.black12,
      spreadRadius: 2.0,
      blurRadius: 5.0,
    ),
  ],
  gradient: LinearGradient(
      colors: [
          Colors.red,
          Colors.deepOrangeAccent,
          Colors.redAccent,
      ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  ),
  borderRadius: BorderRadius.only(
      bottomRight: Radius.circular(30.0),
      bottomLeft: Radius.circular(30.0),
  ),
);


const kMainThemeTextStyle = TextStyle(
  fontSize: 30,
  fontWeight: FontWeight.w500,
  color: Colors.white,
  fontStyle: FontStyle.normal,
  );

final fMainThemeButtonStyle = ButtonStyle(
  backgroundColor: const WidgetStatePropertyAll(Colors.red),
  elevation: const WidgetStatePropertyAll(12.0),
  shadowColor: const WidgetStatePropertyAll(Colors.black),
  shape: WidgetStatePropertyAll(RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(10.0),
  )),
);