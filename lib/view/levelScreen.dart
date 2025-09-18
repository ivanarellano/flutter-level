import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sensors/sensors.dart';

import '../math/conversions.dart';
import 'levelPainter.dart';
import 'levelText.dart';
import '../levelPresenter.dart';
import '../model/rotationModel.dart';

class LevelScreen extends StatefulWidget {
  final LevelPresenter presenter;

  LevelScreen(this.presenter, {Key key, this.title}) : super(key: key);

  final String title;

  @override
  _LevelScreenState createState() => _LevelScreenState();
}

class _LevelScreenState extends State<LevelScreen> implements Level {
  RotationModel rotationModel;

  List<double> accelerometerValues = <double>[0,0,0];
  List<StreamSubscription> streamSubscriptions = <StreamSubscription<dynamic>>[];

  @override
  void initState() {
    super.initState();

    this.widget.presenter.levelScreen = this;

    streamSubscriptions.add(accelerometerEvents.listen((AccelerometerEvent event) {
      setState(() {
        accelerometerValues = <double>[event.x, event.y, event.z];
      });
    }));
  }

  @override
  void refreshLevel(RotationModel model) {
    setState(() {
      rotationModel = model;
    });
  }

  @override
  Widget build(BuildContext context) {
    this.widget.presenter.rotate(accelerometerValues);

    return Scaffold(
        body: Stack(
            children: <Widget>[
              Container(
                  child: CustomPaint(
                    painter: LevelPainter(rotationModel.xAngleRad, rotationModel.zAngleRad),
                    size: Size.infinite,
                  )
              ),
              Center(
                  child: Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.rotationZ(rotationModel.zAngleRad),
                    child: Container(
                        padding: EdgeInsets.only(bottom: 120.0),
                        child: LevelText(
                            radiansToDegrees(rotationModel.xAngleRad).toStringAsFixed(1),
                            rotationModel.isLevel()
                        )
                    ),
                  )
              )
            ]
        )
    );
  }

  @override
  void dispose() {
    super.dispose();
    for (StreamSubscription<dynamic> subscription in streamSubscriptions) {
      subscription.cancel();
    }
  }
}