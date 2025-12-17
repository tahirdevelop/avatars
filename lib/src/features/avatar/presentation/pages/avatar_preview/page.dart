import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zeely_test/src/core/core.dart';
import 'package:zeely_test/src/features/avatar/avatar.dart';

import '../../widgets/fullscreen_video_player.dart';
import 'controller.dart';
import 'widgets/video_overlay_controls.dart';

class AvatarPreviewPage extends StatelessWidget {
  final AvatarEntity avatar;

  const AvatarPreviewPage({
    super.key,
    required this.avatar,
  });

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AvatarPreviewController>(
      create: (_) => injector<AvatarPreviewController>(param1: avatar),
      child: const _AvatarPreviewView(),
    );
  }
}

class _AvatarPreviewView extends StatelessWidget {
  const _AvatarPreviewView();

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<AvatarPreviewController>();

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          FullscreenVideoPlayer(
            videoController: controller.videoController,
            isInitialized: controller.isInitialized,
            onTap: controller.toggleOverlay,
            coverImageUrl: controller.avatar.coverUrl,
            heroTag: 'avatar-${controller.avatar.id}',
          ),
          VideoOverlayControls(
            showOverlay: controller.showOverlay,
            isMuted: controller.isMuted,
            isInitialized: controller.isInitialized,
            avatar: controller.avatar,
            videoController: controller.videoController,
            onMuteToggle: controller.toggleMute,
            onBack: () => Navigator.pop(context),
            onPlayPauseToggle: controller.togglePlayPause,
            onUseInVideo: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}
