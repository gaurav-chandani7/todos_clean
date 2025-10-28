// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:todos_clean/core/di/injection.dart' as _i818;
import 'package:todos_clean/core/network/dio_http_client.dart' as _i47;
import 'package:todos_clean/core/network/http_client.dart' as _i233;
import 'package:todos_clean/features/todos/data/data_sources/remote_data_source.dart'
    as _i941;
import 'package:todos_clean/features/todos/data/repositories/todos_repository_impl.dart'
    as _i381;
import 'package:todos_clean/features/todos/domain/repositories/todos_repository.dart'
    as _i945;
import 'package:todos_clean/features/todos/domain/usecases/fetch_todos_usecase.dart'
    as _i922;
import 'package:todos_clean/features/todos/presentation/bloc/todos_bloc.dart'
    as _i811;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final dioModule = _$DioModule();
    gh.factory<Map<String, dynamic>>(
      () => dioModule.headers,
      instanceName: 'JsonHeaders',
    );
    gh.factory<String>(() => dioModule.baseUrl, instanceName: 'BaseUrl');
    gh.lazySingleton<_i361.Dio>(
      () => dioModule.dio(
        gh<String>(instanceName: 'BaseUrl'),
        gh<Map<String, dynamic>>(instanceName: 'JsonHeaders'),
      ),
    );
    gh.factory<_i233.HttpClient>(() => _i47.DioHttpClient(gh<_i361.Dio>()));
    gh.factory<_i941.RemoteDataSource>(
      () => _i941.RemoteDataSource(gh<_i233.HttpClient>()),
    );
    gh.factory<_i945.TodosRepository>(
      () => _i381.TodosRepositoryImpl(gh<_i941.RemoteDataSource>()),
    );
    gh.factory<_i922.FetchTodosUsecase>(
      () => _i922.FetchTodosUsecase(gh<_i945.TodosRepository>()),
    );
    gh.lazySingleton<_i811.TodosBloc>(
      () => _i811.TodosBloc(gh<_i922.FetchTodosUsecase>()),
    );
    return this;
  }
}

class _$DioModule extends _i818.DioModule {}
