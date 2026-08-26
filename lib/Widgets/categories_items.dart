import 'package:flutter/material.dart';

class CategoriesItems extends StatelessWidget {
   CategoriesItems({super.key, required this.CategoryName, required this.CategoryImage, required this.CategoryColor});
final String CategoryName;
  final String CategoryImage;
  final int CategoryColor;

  @override
  Widget build(BuildContext context) {
    return   Column(
      children: [
        CircleAvatar(
          backgroundColor: Color(CategoryColor),
          radius: 49,
          child: Image.asset(CategoryImage),
        ),
        Text(
         CategoryName,
          style: TextStyle(
            fontWeight: FontWeight.w400,
            fontSize: 15,
            color: Color(0xff6D3805),
          ),
        ),
      ],
    );
  }
}
