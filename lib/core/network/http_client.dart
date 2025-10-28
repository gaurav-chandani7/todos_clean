abstract class HttpClient {
  Future<dynamic> get({
    required String path,
    Map<String, dynamic>? queryParams,
  });
}
