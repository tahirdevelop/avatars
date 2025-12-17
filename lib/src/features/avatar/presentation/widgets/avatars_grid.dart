import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zeely_test/src/features/avatar/avatar.dart';

import 'avatar_card.dart';

class AvatarsGrid extends StatelessWidget {
  final List<AvatarEntity> avatars;
  final void Function(AvatarEntity avatar)? onTap;
  final SliverGridDelegateWithFixedCrossAxisCount? gridDelegate;

  const AvatarsGrid({
    super.key,
    required this.avatars,
    this.onTap,
    this.gridDelegate,
  });

  @override
  Widget build(BuildContext context) {
    bool renderAnimationCompleted = false;

    final delegate = gridDelegate ??
        SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 8.h,
          crossAxisSpacing: 8.w,
          childAspectRatio: 112 / 152,
        );

    final itemHeight = delegate.childAspectRatio * avatars.length;

    final maxAnimationItems = avatars.length > 15
        ? (MediaQuery.of(context).size.height ~/ itemHeight) *
            delegate.crossAxisCount
        : avatars.length;

    return Stack(
      children: [
        GridView.builder(
          padding: EdgeInsets.only(top: 20.h),
          gridDelegate: delegate,
          itemCount: avatars.length,
          itemBuilder: (context, index) {
            final avatar = avatars[index];
            final card = _buildItem(context, avatar);

            if (index <= maxAnimationItems && !renderAnimationCompleted) {
              if (index == maxAnimationItems) renderAnimationCompleted = true;
              return _buildAnimatedItem(context, card, index);
            }

            return card;
          },
        ),
        _buildTopFadeGradient(),
      ],
    );
  }

  Widget _buildTopFadeGradient() {
    return IgnorePointer(
      child: Container(
        height: 35.h,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,
              Colors.white.withOpacity(0.0),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildItem(BuildContext context, AvatarEntity avatar) {
    return AvatarCard(
      avatar: avatar,
      key: ValueKey(avatar.id),
      onTap: () => onTap?.call(avatar),
    );
  }

  Widget _buildAnimatedItem(BuildContext context, Widget child, int index) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.5, end: 1.0),
      duration: Duration(milliseconds: 300 + (index * 50)),
      curve: Curves.easeOutBack,
      builder: (context, scale, child) =>
          Transform.scale(scale: scale, child: child),
      child: child,
    );
  }
}
