import 'package:flutter/foundation.dart';

String _domain = kDebugMode
    ? 'http://10.10.7.41:5005'
    : 'https://your-live-api.com';

class ApiEndPoint {
  ApiEndPoint._();
  static final ApiEndPoint instance = ApiEndPoint._();
  static final String domain = _domain;
  static final String baseUrl = '$_domain/api/v1';
  static final String socket = _domain;

  // Auth / Profile
  static const String register = '/users';
  static const String userProfile = '/users/profile';
  static const String refreshToken = '/refreshToken';
  static const String banner = '/banners';
}
