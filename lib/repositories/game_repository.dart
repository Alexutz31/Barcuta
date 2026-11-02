import 'dart:async';
import 'dart:math' as math;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '../constants/firestore_paths.dart';
import '../models/playing_card.dart';

part 'game_repository_lobby.dart';
part 'game_repository_phase1.dart';
part 'game_repository_phase2.dart';
part 'game_repository_phase3.dart';

class GameRepository {
  final FirebaseFirestore _firestore;
  final math.Random _rng;

  GameRepository({required FirebaseFirestore firestore, math.Random? rng})
      : _firestore = firestore,
        _rng = rng ?? math.Random.secure();
}
