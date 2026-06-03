// lib/core/network/api_error.dart
//
// Достаёт человекочитаемое сообщение из ошибки dio.
// Бэк отдаёт {detail: "..."} или {errors: {...}} (порт extractError из веба).
import 'package:dio/dio.dart';

String describeApiError(Object error) {
  if (error is DioException) {
    final data = error.response?.data;
    if (data is Map) {
      final detail = data['detail'];
      if (detail is String && detail.isNotEmpty) return detail;
      final errors = data['errors'];
      if (errors is Map && errors.isNotEmpty) {
        final first = errors.values.first;
        if (first is List && first.isNotEmpty) return first.first.toString();
        return first.toString();
      }
    }
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return 'Превышено время ожидания. Проверьте соединение.';
      case DioExceptionType.connectionError:
        return 'Нет соединения с сервером.';
      default:
        return 'Что-то пошло не так. Попробуйте ещё раз.';
    }
  }
  return error.toString();
}
