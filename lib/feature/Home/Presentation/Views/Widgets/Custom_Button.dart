import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    required this.backgroundcolor,
    this.fontsize,
    required this.borderRadius,
    required this.textcolor,
    this.onPressed,
  });
  final String text;
  final Color backgroundcolor;
  final double? fontsize;
  final BorderRadius borderRadius;
  final Color textcolor;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        backgroundColor: backgroundcolor,
        shape: RoundedRectangleBorder(
          borderRadius: borderRadius,
        ),
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: GoogleFonts.kaushanScript(
          textStyle: TextStyle(
            color: textcolor,
            fontSize: fontsize,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
