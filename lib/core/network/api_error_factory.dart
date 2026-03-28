import 'package:ecommerce_app_using_bloc/core/network/api_error_model.dart';
import 'package:ecommerce_app_using_bloc/core/network/local_status_codes.dart';
import 'package:flutter/material.dart';

class ApiErrorFactory {
  static ApiErrorModel get defaultError => ApiErrorModel(
    message: "Something went wrong",
    // icon: Icons.error,
    // statusCode: LocalStatusCodes.defaultError,
    // errors: [],
  );
}
