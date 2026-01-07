import 'dart:io';
import '../settings/print_value.dart';
import 'http_helper.dart';

class RestClient {
  static final HttpHelper _httpHelper = HttpHelper();

  static const String baseUrl = "https://work.mobidudes.in/ASB/freezeandfeast";

  static Future<dynamic> login(dynamic requestBody) async {
    Map<String, dynamic> formData = requestBody['formData'] ?? {};

    // Check what field names the API expects
    List<Map<String, dynamic>> files = [
      {}
    ];

    Map<String, dynamic> response = await _httpHelper.postMultipart(
      url: '$baseUrl/api/login',
      formData: formData,
      files: files,
      isRequireAuthentication: false,
    );
    // If response from api come as List '[]' then we write List<dynamic>
    printValue(response);
    return response;
  }

  // PDF Upload API (similar pattern to your verifyOtpForgotPassword)
  static Future<dynamic> signUpScreenCommercial(dynamic requestBody) async {
    try {

      Map<String, dynamic> formData = requestBody['formData'] ?? {};

      // Check what field names the API expects
      List<Map<String, dynamic>> files = [
        {}
      ];

      dynamic response = await _httpHelper.postMultipart(
        url: '$baseUrl/api/register',
        formData: formData,
        files: files,
        isRequireAuthentication: false,
      );

      return response;

    } catch (e) {
      printValue("Signup failed: $e", tag: "ERROR");
      rethrow;
    }
  }
}