import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class ApiErrorModel {
  // final int statusCode;
  final String message;
  // final List<String>? errors;
  // final IconData icon;

  // ApiErrorModel({required this.statusCode, required this.message, required this.errors, required this.icon});
  ApiErrorModel({required this.message});
  factory ApiErrorModel.fromJson(Map<String, dynamic> json) {
    return ApiErrorModel(
      // statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? 'An error occurred',
      // errors: json['errors'] != null ? List<String>.from(json['errors']) : null,
      // icon: json['icon'] != null ? IconData(json['icon']) : Icons.error_outline,
    );
  }
}
