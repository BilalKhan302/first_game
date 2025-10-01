import 'package:flutter_riverpod/legacy.dart';

final scoreProvider = StateProvider<int>((ref) => 0);

enum GameStatus { ready, running, gameOver }

final gameStatusProvider = StateProvider<GameStatus>((ref) => GameStatus.ready);

