import 'dart:convert';

import 'package:http/http.dart' as http;

class Crud {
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
}
