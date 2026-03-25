import 'package:flutter/material.dart';
import 'package:working_with_currencies/constants/constants.dart';
import 'package:working_with_currencies/reusable/reusable_btn.dart';

class FooterSection extends StatelessWidget {

  final VoidCallback sortByDate;
  final VoidCallback sortByBase;
  final String dateTitle;
  final String baseTitle;

  const FooterSection({
    super.key,
    required this.sortByDate,
    required this.sortByBase,
    required this.dateTitle,
    required this.baseTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            'Filtering option',
            style: kMainThemeTextStyle.copyWith(color: Colors.red, fontSize: 14.0),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ReusableBtn(title: dateTitle, onPressed: sortByDate,),
            SizedBox(width: 80.0),
            ReusableBtn(title: baseTitle, onPressed: sortByBase,),
          ],
        )
      ],
    );
  }
}
