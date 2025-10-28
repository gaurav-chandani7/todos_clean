import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:todos_clean/core/errors/failure.dart';
import 'package:todos_clean/core/network/dio_http_client.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late DioHttpClient dioHttpClient;
  late MockDio mockDio;

  setUp(() {
    mockDio = MockDio();
    when(() => mockDio.options).thenReturn(BaseOptions());
    dioHttpClient = DioHttpClient(mockDio);
  });

  group('get', () {
    test('should return data when response is 200', () {
      final responseData = {'': ''};
      final response = Response(
        requestOptions: RequestOptions(path: '/test'),
        statusCode: 200,
        data: responseData,
      );

      when(() => mockDio.get('/test')).thenAnswer((_) async => response);

      final result = dioHttpClient.get(path: '/test');
      expect(result, completion(response.data));

      verify(() => mockDio.get('/test', queryParameters: null));
    });

    test('should return failure when response is not 200', () async {
      final response = Response(
        requestOptions: RequestOptions(path: '/test'),
        statusCode: 400,
        data: {},
      );
      when(() => mockDio.get('/test')).thenAnswer((_) async {
        if (response.statusCode == 400) {
          throw DioException(
            requestOptions: RequestOptions(path: '/test'),
            response: response,
          );
        }
        return response;
      });

      expect(()=> dioHttpClient.get(path: '/test'), throwsA(isA<NetworkFailure>()));
    });
  });
}
