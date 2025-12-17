import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class FullscreenVideoPlayer extends StatelessWidget {
  final VideoPlayerController? videoController;
  final bool isInitialized;
  final VoidCallback onTap;
  final String? heroTag;
  final String coverImageUrl;

  const FullscreenVideoPlayer({
    super.key,
    required this.videoController,
    required this.isInitialized,
    required this.onTap,
    required this.coverImageUrl,
    this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: heroTag ?? 'fullscreen-video-player',
      child: GestureDetector(
        onTap: onTap,
        child: SizedBox.expand(
          child: Stack(
            fit: StackFit.expand,
            children: [
              _buildCoverImage(),
              if (isInitialized && videoController != null) _buildVideoPlayer(),
              if (!isInitialized)
                const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCoverImage() {
    return Image.network(
      coverImageUrl,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => Container(
        color: Colors.black,
      ),
    );
  }

  Widget _buildVideoPlayer() {
    return FittedBox(
      fit: BoxFit.cover,
      child: SizedBox(
        width: videoController!.value.size.width,
        height: videoController!.value.size.height,
        child: VideoPlayer(videoController!),
      ),
    );
  }
}
