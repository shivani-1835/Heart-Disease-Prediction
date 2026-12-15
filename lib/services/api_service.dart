import 'dart:convert';
import 'dart:async'; // for timeout
import 'package:http/http.dart' as http;

class ApiService {
  // If using a real Android/iOS device on same Wi-Fi, use your system IP
  // If testing on Android emulator, use 'http://10.0.2.2:5000/predict'
  static const String _url = 'http://192.168.1.6:5000/predict';

  static Future<int> predict(Map<String, double> data) async {
    try {
      print("📡 Sending request to $_url");
      print("📦 Payload: ${jsonEncode(data)}");

      final response = await http
          .post(
            Uri.parse(_url),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode(data),
          )
          .timeout(const Duration(seconds: 10));

      print("✅ Response status: ${response.statusCode}");
      print("📨 Response body: ${response.body}");

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return json['prediction'];
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } catch (e) {
      print("❌ Error occurred during API call: $e");
      throw Exception('Connection failed: $e');
    }
  }
}
