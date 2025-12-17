import 'package:injectable/injectable.dart';
import 'package:zeely_test/src/features/avatar/avatar.dart';

@injectable
class FilterAvatarsUseCase {
  final AvatarRepository _repository;
  FilterAvatarsUseCase(this._repository);

  Future<List<AvatarEntity>> call(AvatarFilters filters) async {
    final avatars = await _repository.getAvatars();

    return avatars.where((avatar) {
      return (filters.age.isEmpty ||
              filters.age.contains(AgeGroup.fromAge(avatar.age))) &&
          (filters.gender.isEmpty || filters.gender.contains(avatar.gender)) &&
          (filters.mood.isEmpty || filters.mood.contains(avatar.mood)) &&
          (filters.style.isEmpty || filters.style.contains(avatar.style)) &&
          (filters.pose.isEmpty || filters.pose.contains(avatar.pose)) &&
          (filters.ethnicity.isEmpty ||
              filters.ethnicity.contains(avatar.ethnicity));
    }).toList();
  }
}
