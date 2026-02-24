import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

/// Handles all HTTP requests to the PHP backend.
class ApiClient {
  // ========================= GET =========================
  Future<dynamic> getRequest(String url) async {
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return {'status': 'fail'};
    } catch (e) {
      return {'status': 'fail', 'message': e.toString()};
    }
  }

  // ========================= POST =========================
  Future<dynamic> postRequest(String url, Map<String, String> data) async {
    try {
      final response = await http.post(Uri.parse(url), body: data);
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return {'status': 'fail'};
    } catch (e) {
      return {'status': 'fail', 'message': e.toString()};
    }
  }

  // =================== POST WITH FILE ====================
  Future<dynamic> postRequestWithFile(
    String url,
    Map<String, String> data,
    File? file,
  ) async {
    try {
      final request = http.MultipartRequest('POST', Uri.parse(url));

      if (file != null) {
        final multipartFile =
            await http.MultipartFile.fromPath('file', file.path);
        request.files.add(multipartFile);
      }

      data.forEach((key, value) => request.fields[key] = value);

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      try {
        return jsonDecode(response.body);
      } catch (_) {
        return {'status': 'fail', 'message': 'Invalid JSON response'};
      }
    } catch (e) {
      return {'status': 'fail', 'message': e.toString()};
    }
  }
}
