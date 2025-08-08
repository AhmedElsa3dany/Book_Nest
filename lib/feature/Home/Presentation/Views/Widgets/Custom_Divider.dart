import 'package:bookapp/costants.dart';
import 'package:flutter/material.dart';

class CustomDivider extends StatelessWidget {
  const CustomDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 30, top: 20, right: 30),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 2,
              color: kForeign3Color,
            ),
          ),
          Expanded(
            child: Container(
              height: 2,
              color: const Color.fromARGB(255, 239, 248, 3),
            ),
          ),
          Expanded(
            child: Container(
              height: 2,
              color: kForeignColor,
            ),
          ),
          Expanded(
            child: Container(
              height: 2,
              color: kForeign3Color,
            ),
          ),
          Expanded(
            child: Container(
              height: 2,
              color: const Color.fromARGB(255, 239, 248, 3),
            ),
          ),
          Expanded(
            child: Container(
              height: 2,
              color: kForeignColor,
            ),
          ),
        ],
      ),
    );
  }
}
