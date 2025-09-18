import '../math/conversions.dart';

class RotationModel {
  double xAngleRad = 0.0;
  double zAngleRad = 0.0;

  bool isLevel() {
    double xAngleDeg = radiansToDegrees(xAngleRad);

    return (xAngleDeg >= -2 && xAngleDeg <= 2)
        || (xAngleDeg >= 88 && xAngleDeg <= 92);
  }
}