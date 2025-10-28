import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:todos_clean/core/di/injection.config.dart';

final GetIt _getIt = GetIt.instance;

@module
abstract class DioModule {
  @Named('BaseUrl')
  String get baseUrl => "https://jsonplaceholder.typicode.com";
  @Named('JsonHeaders')
  Map<String, dynamic> get headers => {'Accept': 'application/json'};
  @lazySingleton
  Dio dio(@Named('BaseUrl') String baseUrl, @Named('JsonHeaders') Map<String, dynamic> headers) =>
      Dio(BaseOptions(baseUrl: baseUrl, headers: headers));
}

@InjectableInit()
Future<void> configureDependencies() async => _getIt.init();
