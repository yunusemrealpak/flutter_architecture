// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:network_module/network_module.dart' as _i785;

import '../../features/home/data/datasources/home_remote_data_source.dart'
    as _i362;
import '../../features/home/data/repositories/home_repository_impl.dart'
    as _i76;
import '../../features/home/domain/repositories/home_repository.dart' as _i0;
import '../../features/home/domain/usecases/get_home_items.dart' as _i566;
import '../../features/home/presentation/bloc/home_bloc.dart' as _i202;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    await _i785.NetworkModulePackageModule().init(gh);
    gh.factory<_i362.HomeRemoteDataSource>(
      () => _i362.HomeRemoteDataSourceImpl(gh<_i785.DioClient>()),
    );
    gh.factory<_i0.HomeRepository>(
      () => _i76.HomeRepositoryImpl(gh<_i362.HomeRemoteDataSource>()),
    );
    gh.factory<_i566.GetHomeItems>(
      () => _i566.GetHomeItems(gh<_i0.HomeRepository>()),
    );
    gh.factory<_i202.HomeBloc>(() => _i202.HomeBloc(gh<_i566.GetHomeItems>()));
    return this;
  }
}
