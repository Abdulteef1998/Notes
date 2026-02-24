import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

class Crud {
  // ================= GET =================
  Future<dynamic> getRequest(String url) async {
    try {
      var response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return {"status": "fail"};
      }
    } catch (e) {
      return {"status": "fail"};
    }
  }

  // ================= POST =================
  Future<dynamic> postRequest(String url, Map data) async {
    try {
      var response = await http.post(Uri.parse(url), body: data);
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return {"status": "fail"};
      }
    } catch (e) {
      return {"status": "fail"};
    }
  }

  // ================= POST WITH FILE =================
  Future<dynamic> postRequestWithFile(String url, Map data, File? file) async {
    try {
      var request = http.MultipartRequest("POST", Uri.parse(url));

      if (file != null) {
        var multipartFile = await http.MultipartFile.fromPath(
          "file",
          file.path,
        );
        request.files.add(multipartFile);
      }

      data.forEach((key, value) {
        request.fields[key] = value.toString();
      });

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      try {
        return jsonDecode(response.body);
      } catch (e) {
        return {"status": "fail", "message": "Invalid JSON response"};
      }
    } catch (e) {
      return {"status": "fail", "message": e.toString()};
    }
  }
}
