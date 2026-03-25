import 'package:flutter/material.dart';

Future<String?> dateCurrencyDialog(BuildContext context) async {
  return showDialog(context: context, builder: (context){
    String ?selectedDate;
    return AlertDialog(
      title: Text('Search by Date'),
      content: TextField(
        keyboardType: TextInputType.datetime,
        decoration: InputDecoration(
          fillColor: Colors.redAccent,
            hintText: 'Enter date',
            border: OutlineInputBorder(),
        ),
        onChanged: (value) => selectedDate = value,
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
        TextButton(onPressed: () => Navigator.pop(context, selectedDate), child: Text('OK')),
      ],
    );
  });
}
