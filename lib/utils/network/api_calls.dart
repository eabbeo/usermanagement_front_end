import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl;

  const ApiService({required this.baseUrl});

  Future<http.Response?> getRequest(
    String endpoint,
    String? bearerToken,
  ) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/$endpoint'),
        headers: {"Authorization": "Bearer $bearerToken"},
      );
      return response;
    } catch (e) {
      // print('Error in getRequest: $e');
      return null;
    }
  }

  Future<http.Response?> postRequest(
    String endpoint,
    Map<String, dynamic> data,
    String? bearerToken,
  ) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/$endpoint'),
        body: jsonEncode(data),
        headers: {"Authorization": "Bearer $bearerToken"},
      );
      return response;
    } catch (e) {
      // print('Error in postRequest: $e');
      return null;
    }
  }

  //"Authorization": "Bearer $bearerToken",
  Future<http.Response?> putRequest(
    String endpoint,
    Map<String, dynamic> data,
    String? bearerToken,
  ) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/$endpoint'),
        body: jsonEncode(data),
        headers: {"Authorization": "Bearer $bearerToken"},
      );
      return response;
    } catch (e) {
      // print('Error in postRequest: $e');
      return null;
    }
  }

  Future<void> deleteRequest(String endpoint, String? bearerToken) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/$endpoint'),
        headers: {"Authorization": "Bearer $bearerToken"},
      );
      if (response.statusCode == 200) {
        // print("Data deleted successfully");
      } else {
        // print('Error deleting data: ${response.statusCode}');
      }
    } catch (e) {
      // print('Error in deleteRequest: $e');
    }
  }
}
