import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:video_player/video_player.dart';

class CenterPlayButton extends StatelessWidget {
  final VideoPlayerController? videoController;
  final bool isInitialized;
  final VoidCallback onToggle;

  const CenterPlayButton({
    super.key,
    required this.videoController,
    required this.isInitialized,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    if (!isInitialized || videoController == null) {
      return const SizedBox.shrink();
    }

    if (videoController!.value.isPlaying) {
      return const SizedBox.shrink();
    }

    return Center(
      child: GestureDetector(
        onTap: onToggle,
        child: Container(
          width: 64.w,
          height: 64.h,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.3),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.play_arrow,
            color: Colors.white,
            size: 40.sp,
          ),
        ),
      ),
    );
  }
}
