import 'dart:ui';

import 'package:flame/components.dart';
import 'package:flame/game.dart';

class EndlessRunnerGame extends FlameGame {
  late final Player _player;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    camera.viewfinder.anchor = Anchor.center;

    _player = Player()
      ..position = Vector2(100, size.y / 2)
      ..anchor = Anchor.center;
    add(_player);
  }

  @override
  void update(double dt) {
    super.update(dt);
    // Placeholder: world scroll simulation
    camera.viewfinder.position.x += 150 * dt;
  }
}

class Player extends RectangleComponent {
  Player()
      : super(
          size: Vector2(40, 40),
          paint: Paint()..color = const Color(0xFF42A5F5),
        );
}

