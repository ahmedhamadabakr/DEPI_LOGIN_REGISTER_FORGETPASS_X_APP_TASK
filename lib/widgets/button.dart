import 'package:flutter/material.dart';

class ButtonClick extends StatelessWidget {
  ButtonClick({
    super.key,
    required this.title,
    this.icon,
    required this.backgroundColor,
    required this.textcolor,
    this.borderColor,
    this.onPressed,
  });

  final String title;
  final Widget? icon;
  final Color backgroundColor;
  final Color textcolor;
  final Color? borderColor;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: icon,
        label: Text(title, style: TextStyle(color: textcolor)),
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: Colors.black,
          minimumSize: Size(300, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          side: borderColor != null
              ? BorderSide(color: borderColor!, width: .5)
              : BorderSide.none,
        ),
      ),
    );
  }
}
