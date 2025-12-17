import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:video_player/video_player.dart';
import 'package:zeely_test/src/core/core.dart';

class VideoProgressBar extends StatelessWidget {
  final VideoPlayerController videoController;

  const VideoProgressBar({
    super.key,
    required this.videoController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        VideoProgressIndicator(
          videoController,
          allowScrubbing: true,
          colors: const VideoProgressColors(
            playedColor: Colors.white,
            bufferedColor: Colors.white30,
            backgroundColor: Colors.white10,
          ),
          padding: EdgeInsets.zero,
        ),
        SizedBox(height: 4.h),
        _buildTimeStamps(context),
      ],
    );
  }

  Widget _buildTimeStamps(BuildContext context) {
    final position = videoController.value.position;
    final duration = videoController.value.duration;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          _formatDuration(position),
          style: Theme.of(context).textTheme.videoTimestamp,
        ),
        Text(
          _formatDuration(duration),
          style: Theme.of(context).textTheme.videoTimestamp,
        ),
      ],
    );
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }
}
