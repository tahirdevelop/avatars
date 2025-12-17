import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import 'package:zeely_test/src/features/avatar/avatar.dart';

@LazySingleton(as: AvatarRepository)
class AvatarRepositoryImpl implements AvatarRepository {
  List<AvatarEntity> avatars = [];

  @override
  Future<List<AvatarEntity>> getAvatars() async {
    if (avatars.isEmpty) avatars = await fetchAvatars();
    return avatars;
  }

  @override
  Future<AvatarFilters> getFiltersOptions() async {
    final avatars = await getAvatars();
    return AvatarFilters.extract(avatars);
  }

  Future<List<AvatarEntity>> fetchAvatars() async {
    await Future.delayed(const Duration(seconds: 1));

    final String jsonString =
        await rootBundle.loadString('assets/data/avatars.json');

    final List<dynamic> jsonList = json.decode(jsonString);

    return jsonList
        .map((json) => AvatarEntity.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
