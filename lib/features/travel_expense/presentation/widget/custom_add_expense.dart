import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:flutter/material.dart';

class CustomAddExpense extends StatefulWidget {
  const CustomAddExpense({super.key});

  @override
  State<CustomAddExpense> createState() => _CustomAddExpenseState();
}

class _CustomAddExpenseState extends State<CustomAddExpense> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text("Add To-Do", style: TextFontStyle.headline20w600c2C3E50fPro),
        GestureDetector(
          onTap: () {
            NavigationService.goBack;
          },
          child: Icon(Icons.close),
        ),
      ],
    );
  }
}
