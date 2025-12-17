import 'package:zeely_test/src/features/avatar/avatar.dart';

abstract class AvatarRepository {
  Future<List<AvatarEntity>> getAvatars();
  Future<AvatarFilters> getFiltersOptions();
}
