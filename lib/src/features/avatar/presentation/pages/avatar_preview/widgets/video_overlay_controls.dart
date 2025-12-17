import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:zeely_test/src/features/avatar/avatar.dart';

import '../../../widgets/center_play_button.dart';
import 'video_bottom_section.dart';
import 'video_control_bar.dart';

class VideoOverlayControls extends StatelessWidget {
  final bool showOverlay;
  final bool isMuted;
  final bool isInitialized;
  final AvatarEntity avatar;
  final VideoPlayerController? videoController;
  final VoidCallback onMuteToggle;
  final VoidCallback onBack;
  final VoidCallback onPlayPauseToggle;
  final VoidCallback onUseInVideo;

  const VideoOverlayControls({
    super.key,
    required this.showOverlay,
    required this.isMuted,
    required this.isInitialized,
    required this.avatar,
    required this.videoController,
    required this.onMuteToggle,
    required this.onBack,
    required this.onPlayPauseToggle,
    required this.onUseInVideo,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: showOverlay ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 300),
      child: IgnorePointer(
        ignoring: !showOverlay,
        child: Container(
          decoration: _buildGradientDecoration(),
          child: SafeArea(
            child: Column(
              children: [
                VideoControlBar(
                  isMuted: isMuted,
                  onMuteToggle: onMuteToggle,
                  onBack: onBack,
                ),
                Expanded(
                  child: CenterPlayButton(
                    videoController: videoController,
                    isInitialized: isInitialized,
                    onToggle: onPlayPauseToggle,
                  ),
                ),
                VideoBottomSection(
                  avatar: avatar,
                  videoController: videoController,
                  isInitialized: isInitialized,
                  onUseInVideo: onUseInVideo,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  BoxDecoration _buildGradientDecoration() {
    return BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.black.withOpacity(0.3),
          Colors.transparent,
          Colors.transparent,
          Colors.black.withOpacity(0.75),
          Colors.black.withOpacity(0.95),
        ],
        stops: const [0.0, 0.15, 0.45, 0.75, 1.0],
      ),
    );
  }
}
