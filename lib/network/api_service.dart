import 'package:dio/dio.dart';

class ApiService {
  final String apiUrl;
  late Dio _dio;

  ApiService(this.apiUrl) {
    _dio = Dio();

    _dio.interceptors.add(InterceptorsWrapper(
      onError: (DioException e, ErrorInterceptorHandler handler) {
        switch (e.type) {
          case DioExceptionType.connectTimeout:
            return handler.next(DioException(
              error: 'Ошибка подключения к серверу',
              type: e.type,
              requestOptions: e.requestOptions,
            ));
          case DioExceptionType.receiveTimeout:
            return handler.next(DioException(
              error: 'Таймаут при получении данных',
              type: e.type,
              requestOptions: e.requestOptions,
            ));
          case DioExceptionType.sendTimeout:
            return handler.next(DioException(
              error: 'Таймаут при отправке данных',
              type: e.type,
              requestOptions: e.requestOptions,
            ));
          case DioExceptionType.other:
            return handler.next(DioException(
              error: 'Неизвестная ошибка: ${e.error}',
              type: e.type,
              requestOptions: e.requestOptions,
            ));
          case DioExceptionType.response:
            return handler.next(DioException(
              error: 'Ошибка сервера: ${e.response?.data}',
              type: e.type,
              requestOptions: e.requestOptions,
            ));
        }
      },
    ));
  }
}
