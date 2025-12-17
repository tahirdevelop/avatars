import 'package:injectable/injectable.dart';
import 'package:zeely_test/src/features/avatar/avatar.dart';

@injectable
class GetFiltersOptionsUseCase {
  final AvatarRepository _repository;
  GetFiltersOptionsUseCase(this._repository);

  Future<AvatarFilters> call() => _repository.getFiltersOptions();
}
