import 'package:dio/dio.dart';
import 'package:ecommerce_app_using_bloc/core/network/api_error_factory.dart';
import 'package:ecommerce_app_using_bloc/core/network/api_error_model.dart';
import 'package:ecommerce_app_using_bloc/core/network/dio_exception_type_extension.dart';
import 'package:ecommerce_app_using_bloc/core/network/local_status_codes.dart';
import 'package:flutter/material.dart';

class ApiErrorHandler {
  static ApiErrorModel handle(dynamic e) {
    if (e is Exception) {
      if (e is DioException) {
        return e.when(
          connectionError: () => ApiErrorModel(
            message:
                "No internet connection. Please check your Wi-Fi or mobile data.",
            // icon: Icons.wifi_off,
            // statusCode: LocalStatusCodes.connectionError,
            // errors: [],
          ),
          connectionTimeout: () => ApiErrorModel(
            message:
                "The connection took too long. Try checking your internet or try again later.",
            // icon: Icons.timer_off,
            // statusCode: LocalStatusCodes.connectionTimeout,
            // errors: [],
          ),
          sendTimeout: () => ApiErrorModel(
            message: "Request timed out while sending data. Please try again.",
            // icon: Icons.send,
            // statusCode: LocalStatusCodes.sendTimeout,
            // errors: [],
          ),
          receiveTimeout: () => ApiErrorModel(
            message: "Server took too long to respond. Please try again later.",
            // icon: Icons.downloading,
            // statusCode: LocalStatusCodes.receiveTimeout,
            // errors: [],
          ),
          badCertificate: () => ApiErrorModel(
            message:
                "Security issue detected with the server. Connection not secure.",
            // icon: Icons.security,
            // statusCode: LocalStatusCodes.badCertificate,
            // errors: [],
          ),
          badResponse: () => ApiErrorModel(
            message:
                "Server returned an unexpected response. Please try again.",
            // icon: Icons.warning,
            // statusCode: e.response?.statusCode ?? LocalStatusCodes.badResponse,
            // errors: [],
          ),
          cancel: () => ApiErrorModel(
            message: "The request was cancelled. Please try again.",
            // icon: Icons.cancel,
            // statusCode: LocalStatusCodes.cancel,
            // errors: [],
          ),
          unknown: () => ApiErrorModel(
            message:
                "Something went wrong. Please check your connection and try again.",
            // icon: Icons.error_outline,
            // statusCode: LocalStatusCodes.unknown,
            // errors: [],
          ),
        );
      } else {
        return ApiErrorFactory.defaultError;
      }
    }
    return ApiErrorFactory.defaultError;
  }
}
