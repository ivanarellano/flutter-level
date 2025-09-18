import 'package:flutter/material.dart';

class LevelText extends StatelessWidget {
  LevelText(this.angleText, this.isLevel);

  final String angleText;
  final bool isLevel;
  final Color colorOnLevel = Colors.green;
  final Color colorOnNotLevel = Colors.black87;

  @override
  Widget build(BuildContext context) {
    return Text(
        getText(),
        style: TextStyle(
            fontSize: 50,
            fontWeight: FontWeight.bold,
            color: getColor()
        )
    );
  }

  String getText() => '$angleText\u00B0';

  Color getColor() => isLevel ? colorOnLevel : colorOnNotLevel;
}