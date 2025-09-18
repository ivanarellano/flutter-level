import 'package:test/test.dart';
import 'dart:math';

import 'package:flyclops_level/levelPresenter.dart';
import 'package:flyclops_level/view/levelText.dart';

const double gravity = 9.8;

List<double> portraitUprightAccelerometer = [0.0, gravity, 0.0];
List<double> portraitUpsideDownAccelerometer = [0.0, -gravity, 0.0];

List<double> landscapeOnPhonesLeftAccelerometer = [gravity, 0.0, 0.0];
List<double> landscapeOnPhonesRightAccelerometer = [-gravity, 0.0, 0.0];

List<double> portraitUpright_tilted_AxisAccelerometer = [0.0, gravity, 5.0];
List<double> landscapeOnPhonesLeft_tilted_AxisAccelerometer = [gravity, 0.0, 5.0];

LevelPresenter rotateScreen(List<double> accelerometer) {
  var p = new LevelPresenter();
  p.rotate(accelerometer);
  return p;
}

void main() {
  group('Rotation', () {
    group('Should rotate to portrait view', () {
      test('Upright position', () {
        final presenter = rotateScreen(portraitUprightAccelerometer);

        expect(presenter.rotationModel.xAngleRad, pi/2);
        expect(presenter.rotationModel.zAngleRad, 0);
      });

      test('Upside down position', () {
        final presenter = rotateScreen(portraitUpsideDownAccelerometer);

        expect(presenter.rotationModel.xAngleRad, pi/2);
        expect(presenter.rotationModel.zAngleRad, pi);
      });
    });

    group('Should rotate to landscape view', () {
      test("On phone's left side", () {
        final presenter = rotateScreen(landscapeOnPhonesLeftAccelerometer);

        expect(presenter.rotationModel.xAngleRad, pi/2);
        expect(presenter.rotationModel.zAngleRad, pi/2);
      });

      test("On phone's right side", () {
        final presenter = rotateScreen(landscapeOnPhonesRightAccelerometer);

        expect(presenter.rotationModel.xAngleRad, pi/2);
        expect(presenter.rotationModel.zAngleRad, -(pi/2));
      });
    });

    group('Is level when', () {
      test('Upright position', () {
        final presenter = rotateScreen(portraitUprightAccelerometer);

        expect(presenter.rotationModel.isLevel(), true);
      });

      test('Upside down position', () {
        final presenter = rotateScreen(portraitUpsideDownAccelerometer);

        expect(presenter.rotationModel.isLevel(), true);
      });

      test('On phone\'s left side, When horizontal', () {
        final presenter = rotateScreen(landscapeOnPhonesLeftAccelerometer);

        expect(presenter.rotationModel.isLevel(), true);
      });

      test('On phone\'s right side, When horizontal', () {
        final presenter = rotateScreen(landscapeOnPhonesRightAccelerometer);

        expect(presenter.rotationModel.isLevel(), true);
      });
    });

    group('Is not level when', () {
      test('Tilted on x-axis', () {
        final presenter = rotateScreen(portraitUpright_tilted_AxisAccelerometer);

        expect(presenter.rotationModel.isLevel(), false);
      });

      test('Tilted on z-axis', () {
        final presenter = rotateScreen(landscapeOnPhonesLeft_tilted_AxisAccelerometer);

        expect(presenter.rotationModel.isLevel(), false);
      });
    });
  });

  group('Level text', () {
    test('Should show level text color', () {
      final levelText = LevelText("", true);

      expect(levelText.getColor(), levelText.colorOnLevel);
    });

    test('Should show not-level text color', () {
      final levelText = LevelText("", false);

      expect(levelText.getColor(), levelText.colorOnNotLevel);
    });

    test('Should show degrees symbol', () {
      final levelText = LevelText("90", false);

      expect(levelText.getText(), "90\u00B0");
    });
  });
}
