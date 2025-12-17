import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zeely_test/src/core/core.dart';
import 'package:zeely_test/src/features/avatar/avatar.dart';

class AvatarCard extends StatelessWidget {
  final AvatarEntity avatar;
  final VoidCallback? onTap;

  const AvatarCard({
    super.key,
    required this.avatar,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Hero(
        tag: 'avatar-${avatar.id}',
        child: Container(
          decoration: _buildDecoration(),
          child: Stack(
            children: [
              _buildGradientOverlay(),
              _buildTextInfo(context),
            ],
          ),
        ),
      ),
    );
  }

  BoxDecoration _buildDecoration() {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(8.r),
      border: Border.all(
        color: Colors.black.withOpacity(0.05),
        width: 1,
      ),
      image: DecorationImage(
        image: NetworkImage(avatar.coverUrl),
        fit: BoxFit.cover,
      ),
    );
  }

  Widget _buildGradientOverlay() {
    return Positioned.fill(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.transparent,
              Colors.black.withOpacity(0.8),
            ],
            stops: const [0.5, 1.0],
          ),
        ),
      ),
    );
  }

  Widget _buildTextInfo(BuildContext context) {
    return Positioned(
      left: 8.w,
      bottom: 8.h,
      right: 8.w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildName(context),
          SizedBox(height: 2.h),
          _buildSecondaryInfo(context),
        ],
      ),
    );
  }

  Widget _buildName(BuildContext context) {
    return Text(
      avatar.name,
      style: Theme.of(context).textTheme.cardLabel,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildSecondaryInfo(BuildContext context) {
    return Text(
      '${avatar.gender}  ·  ${avatar.age}',
      style: Theme.of(context).textTheme.cardCaption,
    );
  }
}
