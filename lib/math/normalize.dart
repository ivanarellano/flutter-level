import 'dart:math';

const double kEpsilon = 1.0e-6;

// https://github.com/jvanverth/essentialmath/blob/master/src/common/IvMath/IvVector3.cpp#L234
/// Get a unit vector
List<double> normalize(double x, double y, double z) {
  double lengthSquared = x*x + y*y + z*z;

  if (isZero(lengthSquared)) {
    return [0, 0, 0];
  }

  double factor = 1.0 / sqrt(lengthSquared);

  return [
    x * factor,
    y * factor,
    z * factor
  ];
}

// https://github.com/jvanverth/essentialmath/blob/master/src/common/IvMath/IvMath.h#L116
/// Is this floating point value close to zero?
bool isZero(double a, {double epsilon = kEpsilon}) {
  return a.abs() <= epsilon;
}