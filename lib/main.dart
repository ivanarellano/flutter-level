import 'package:flutter/material.dart';
import 'package:flyclops_level/levelPresenter.dart';

import 'view/levelScreen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Level',
      home: LevelScreen(new LevelPresenter(), title: 'Level')
    );
  }
}