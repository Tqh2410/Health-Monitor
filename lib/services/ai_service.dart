import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../utils/app_constants.dart';

class AiService {
  AiService({required this.apiKey});

  final String apiKey;

  Future<Map<String, dynamic>> recognizeFood(File imageFile) async {
    final uri = Uri.parse('${AppConstants.apiBaseUrl}${AppConstants.foodRecognitionEndpoint}');
    final request = http.MultipartRequest('POST', uri)
      ..headers['Authorization'] = 'Bearer $apiKey'
      ..files.add(await http.MultipartFile.fromPath('image', imageFile.path));

    final response = await request.send();
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw StateError('AI request failed: ${response.statusCode}');
    }
    final body = await response.stream.bytesToString();
    return jsonDecode(body) as Map<String, dynamic>;
  }
}
