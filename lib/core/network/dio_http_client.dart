import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:todos_clean/core/errors/failure.dart';
import 'package:todos_clean/core/network/http_client.dart';

@Injectable(as: HttpClient)
class DioHttpClient implements HttpClient {
  final Dio _dio;
  DioHttpClient(this._dio);
  @override
  Future get({required String path, Map<String, dynamic>? queryParams}) async {
    try {
      final response = await _dio.get(path, queryParameters: queryParams);
      return response.data;
    } on DioException {
      throw NetworkFailure();
    } catch (e) {
      throw UnknownFailure();
    }
  }
}
