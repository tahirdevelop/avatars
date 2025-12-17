import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:video_player/video_player.dart';
import 'package:zeely_test/src/core/core.dart';
import 'package:zeely_test/src/features/avatar/avatar.dart';

import '../../../widgets/avatar_info.dart';
import '../../../widgets/video_progress_bar.dart';

class VideoBottomSection extends StatelessWidget {
  final AvatarEntity avatar;
  final VideoPlayerController? videoController;
  final bool isInitialized;
  final VoidCallback onUseInVideo;

  const VideoBottomSection({
    super.key,
    required this.avatar,
    required this.videoController,
    required this.isInitialized,
    required this.onUseInVideo,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AvatarInfo(avatar: avatar),
          SizedBox(height: 12.h),
          if (isInitialized && videoController != null)
            VideoProgressBar(videoController: videoController!),
          SizedBox(height: 16.h),
          _buildUseInVideoButton(context),
          SizedBox(height: 8.h),
        ],
      ),
    );
  }

  Widget _buildUseInVideoButton(BuildContext context) {
    return PrimaryButton(
      text: 'Use in video',
      onPressed: onUseInVideo,
      backgroundColor: Theme.of(context).colorScheme.success,
      textColor: Colors.black,
    );
  }
}
