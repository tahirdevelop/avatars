// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i1;
import 'package:injectable/injectable.dart' as _i2;
import 'package:zeely_test/src/features/avatar/avatar.dart' as _i4;
import 'package:zeely_test/src/features/avatar/data/repositories/avatar_repository.dart'
    as _i5;
import 'package:zeely_test/src/features/avatar/domain/usecases/filter_avatars_usecase.dart'
    as _i6;
import 'package:zeely_test/src/features/avatar/domain/usecases/get_avatars_usecase.dart'
    as _i7;
import 'package:zeely_test/src/features/avatar/domain/usecases/get_filters_options.dart'
    as _i8;
import 'package:zeely_test/src/features/avatar/presentation/pages/avatar_preview/controller.dart'
    as _i3;
import 'package:zeely_test/src/features/avatar/presentation/pages/avatars/controller.dart'
    as _i9;

extension GetItInjectableX on _i1.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i1.GetIt init({
    String? environment,
    _i2.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i2.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.factoryParam<_i3.AvatarPreviewController, _i4.AvatarEntity, dynamic>((
      avatar,
      _,
    ) =>
        _i3.AvatarPreviewController(avatar));
    gh.lazySingleton<_i4.AvatarRepository>(() => _i5.AvatarRepositoryImpl());
    gh.factory<_i6.FilterAvatarsUseCase>(
        () => _i6.FilterAvatarsUseCase(gh<_i4.AvatarRepository>()));
    gh.factory<_i7.GetAvatarsUseCase>(
        () => _i7.GetAvatarsUseCase(gh<_i4.AvatarRepository>()));
    gh.factory<_i8.GetFiltersOptionsUseCase>(
        () => _i8.GetFiltersOptionsUseCase(gh<_i4.AvatarRepository>()));
    gh.factory<_i9.AvatarsController>(() => _i9.AvatarsController(
          gh<_i4.GetAvatarsUseCase>(),
          gh<_i4.GetFiltersOptionsUseCase>(),
          gh<_i4.FilterAvatarsUseCase>(),
        ));
    return this;
  }
}
