 import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import '../../data/models/ambience_model.dart';

class MiniPlayerController {
  static AudioPlayer player = AudioPlayer();

  static ValueNotifier<Ambience?> currentAmbience =
      ValueNotifier(null);

  static ValueNotifier<bool> isPlaying =
      ValueNotifier(false);
}