import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:zeely_test/src/features/avatar/avatar.dart';
import 'package:zeely_test/src/features/avatar/presentation/pages/avatar_preview/page.dart';

@injectable
class AvatarsController extends ChangeNotifier {
  final GetAvatarsUseCase _getAvatarsUseCase;
  final GetFiltersOptionsUseCase _getFiltersOptionsUseCase;
  final FilterAvatarsUseCase _filterAvatarsUseCase;

  bool isLoading = false;
  List<AvatarEntity> avatars = [];

  AvatarFilters filterOptions = const AvatarFilters();
  AvatarFilters appliedFilters = const AvatarFilters();

  AvatarsController(
    this._getAvatarsUseCase,
    this._getFiltersOptionsUseCase,
    this._filterAvatarsUseCase,
  ) {
    _fetchData();
  }

  Future<void> _fetchData() async {
    isLoading = true;
    notifyListeners();

    try {
      avatars = await _getAvatarsUseCase();
      filterOptions = await _getFiltersOptionsUseCase();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void applyFilters(AvatarFilters filters) async {
    appliedFilters = filters;
    isLoading = true;
    notifyListeners();

    try {
      avatars = await _filterAvatarsUseCase(filters);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void handleTapAvatarCard(
    BuildContext context,
    AvatarEntity avatar,
  ) {
    // TODO: Refactor (вынести в custom transitions)
    Navigator.push(
      context,
      PageRouteBuilder(
        transitionsBuilder: (_, animation, __, child) =>
            FadeTransition(opacity: animation, child: child),
        pageBuilder: (
          BuildContext context,
          Animation<double> animation,
          Animation<double> secondaryAnimation,
        ) {
          return AvatarPreviewPage(avatar: avatar);
        },
      ),
    );
  }
}
