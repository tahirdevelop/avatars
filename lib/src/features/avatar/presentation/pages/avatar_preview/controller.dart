import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:video_player/video_player.dart';
import 'package:zeely_test/src/features/avatar/avatar.dart';

@injectable
class AvatarPreviewController extends ChangeNotifier {
  final AvatarEntity avatar;

  VideoPlayerController? videoController;
  bool isMuted = false;
  bool isInitialized = false;
  bool showOverlay = true;
  Timer? hideTimer;

  AvatarPreviewController(@factoryParam this.avatar) {
    _initializeVideo();
  }

  Future<void> _initializeVideo() async {
    try {
      videoController = VideoPlayerController.networkUrl(
        Uri.parse(avatar.previewVideoUrl),
      );

      await videoController!.initialize();
      await videoController!.setLooping(true);
      videoController!.addListener(_onVideoControllerUpdate);
      await videoController!.play();

      isInitialized = true;
      notifyListeners();
      _startHideTimer();
    } catch (e) {}
  }

  void _onVideoControllerUpdate() {
    notifyListeners();
  }

  void toggleOverlay() {
    showOverlay = !showOverlay;
    notifyListeners();

    if (showOverlay) {
      _startHideTimer();
    } else {
      _cancelHideTimer();
    }
  }

  void _startHideTimer() {
    _cancelHideTimer();
    hideTimer = Timer(const Duration(seconds: 3), () {
      showOverlay = false;
      notifyListeners();
    });
  }

  void _cancelHideTimer() {
    hideTimer?.cancel();
    hideTimer = null;
  }

  void togglePlayPause() {
    if (videoController == null || !isInitialized) return;

    if (videoController!.value.isPlaying) {
      videoController!.pause();
    } else {
      videoController!.play();
    }
    notifyListeners();
  }

  void toggleMute() {
    if (videoController == null || !isInitialized) return;

    isMuted = !isMuted;
    videoController!.setVolume(isMuted ? 0.0 : 1.0);
    notifyListeners();
  }

  @override
  void dispose() {
    _cancelHideTimer();
    videoController?.removeListener(_onVideoControllerUpdate);
    videoController?.dispose();
    super.dispose();
  }
}
