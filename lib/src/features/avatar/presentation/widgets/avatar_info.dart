import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zeely_test/src/core/core.dart';
import 'package:zeely_test/src/features/avatar/avatar.dart';

class AvatarInfo extends StatelessWidget {
  final AvatarEntity avatar;

  const AvatarInfo({
    super.key,
    required this.avatar,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          avatar.name,
          style: Theme.of(context)
              .textTheme
              .heading1
              .copyWith(color: Colors.white),
        ),
        SizedBox(height: 4.h),
        Text(
          '${avatar.gender} • ${avatar.age}',
          style: Theme.of(context).textTheme.videoInfo,
        ),
      ],
    );
  }
}
