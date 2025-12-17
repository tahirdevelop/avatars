import 'package:injectable/injectable.dart';
import 'package:zeely_test/src/features/avatar/avatar.dart';

@injectable
class GetAvatarsUseCase {
  final AvatarRepository _repository;

  GetAvatarsUseCase(this._repository);

  Future<List<AvatarEntity>> call() async {
    return await _repository.getAvatars();
  }
}
