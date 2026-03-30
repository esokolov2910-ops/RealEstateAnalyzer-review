import 'dart:io';
import 'package:http/http.dart' as http;
import 'dart:convert';

class OcrRepository {
  Future<Map<String, dynamic>> processImage(File image) async {
    var request = http.MultipartRequest(
      'POST',
      Uri.parse('http://10.0.2.2:8000/ocr'),
    );

    request.files.add(
      await http.MultipartFile.fromPath('file', image.path),
    );

    var response = await request.send();

    if (response.statusCode == 200) {
      var responseData = await response.stream.bytesToString();
      return jsonDecode(responseData);
    } else {
      throw Exception('Ошибка OCR');
    }
  }
}