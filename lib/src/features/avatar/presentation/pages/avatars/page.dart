import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:zeely_test/src/core/core.dart';
import 'package:zeely_test/src/features/avatar/avatar.dart';

import '../../widgets/avatars_grid.dart';
import 'controller.dart';
import 'widgets/filters_toolbar.dart';

class AvatarsPage extends StatelessWidget {
  const AvatarsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AvatarsController>(
      lazy: false,
      create: (_) => injector<AvatarsController>(),
      child: const _AvatarsView(),
    );
  }
}

class _AvatarsView extends StatelessWidget {
  const _AvatarsView();

  @override
  Widget build(BuildContext context) {
    return _buildLayout(
      context: context,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTitle(context),
          SizedBox(height: 16.h),
          const FiltersToolbar(),
          SizedBox(height: 4.h),
          _buildAvatarsGrid(context),
        ],
      ),
    );
  }

  Widget _buildLayout({required BuildContext context, required Widget child}) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: child,
        ),
      ),
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Text(
      'All avatars',
      style: Theme.of(context).textTheme.heading1,
    );
  }

  Widget _buildAvatarsGrid(BuildContext context) {
    final controller = context.read<AvatarsController>();
    final isLoading = context.select<AvatarsController, bool>(
      (controller) => controller.isLoading,
    );
    final avatars = context.select<AvatarsController, List<AvatarEntity>>(
      (controller) => controller.avatars,
    );

    return Expanded(
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: isLoading
            ? const Center(
                key: ValueKey('loading'),
                child: CircularProgressIndicator(),
              )
            : AvatarsGrid(
                key: ValueKey(avatars.length),
                avatars: avatars,
                onTap: (avatar) =>
                    controller.handleTapAvatarCard(context, avatar),
              ),
      ),
    );
  }
}
