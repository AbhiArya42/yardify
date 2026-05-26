import 'package:dio/dio.dart';
import '../config/app_config.dart';

class ApiInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Add auth token or standard headers here
    options.headers['Content-Type'] = 'application/json';
    options.headers['Accept'] = 'application/json';
    
    if (AppConfig.enableLogs) {
      print('--> ${options.method} ${options.path}');
      print('Headers: ${options.headers}');
      if (options.data != null) {
        print('Body: ${options.data}');
      }
    }
    
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (AppConfig.enableLogs) {
      print('<-- ${response.statusCode} ${response.requestOptions.path}');
      print('Response Data: ${response.data}');
    }
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (AppConfig.enableLogs) {
      print('<-- ERROR ${err.response?.statusCode} ${err.requestOptions.path}');
      print('Error Message: ${err.message}');
    }
    super.onError(err, handler);
  }
}
