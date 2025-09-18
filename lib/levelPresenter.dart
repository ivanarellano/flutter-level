import 'dart:math';

import 'math/normalize.dart';
import 'model/rotationModel.dart';

class Level {
  void refreshLevel(RotationModel model) {}
}

class Presenter {
  void rotate(List<double> accelerometerValues) {}
  set levelScreen(Level view) {}
}

class LevelPresenter implements Presenter {
  RotationModel rotationModel;
  Level levelView;

  LevelPresenter() {
    this.rotationModel = new RotationModel();
  }

  @override
  set levelScreen(Level view) {
    levelView = view;
  }

  @override
  void rotate(List<double> accelerometerValues) {
    double x = accelerometerValues[0];
    double y = accelerometerValues[1];
    double z = accelerometerValues[2];
    double len2dSq = x * x + y * y;

    double zAngle;
    if (len2dSq >= -0.09 && len2dSq <= 0.09) {
      zAngle = 0.0;
    } else {
      double len2d = sqrt(len2dSq);
      zAngle = atan2(x / len2d, y / len2d);
    }

    List<double> unitVec = normalize(x, y, z);

    rotationModel.xAngleRad = acos(unitVec[2]);
    rotationModel.zAngleRad = zAngle;

    levelView?.refreshLevel(rotationModel);
  }
}