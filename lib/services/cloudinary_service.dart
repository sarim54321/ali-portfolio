import 'dart:convert';
import 'dart:typed_data';
import 'package:http/http.dart' as http;

/// Uploads images to Cloudinary using an unsigned upload preset.
/// Replace the two constants below with your own values from
/// Cloudinary Dashboard → Settings → Upload → Upload presets.
class CloudinaryService {
  static const String cloudName = 'daspge0sf';
  static const String uploadPreset = 'vision-tech';

  static Future<String?> uploadImage(Uint8List bytes, String filename) async {
    final url =
        Uri.parse('https://api.cloudinary.com/v1_1/$cloudName/image/upload');
    final request = http.MultipartRequest('POST', url)
      ..fields['upload_preset'] = uploadPreset
      ..files
          .add(http.MultipartFile.fromBytes('file', bytes, filename: filename));

    final response = await request.send();
    if (response.statusCode == 200) {
      final body = await response.stream.bytesToString();
      final data = jsonDecode(body) as Map<String, dynamic>;
      return data['secure_url'] as String?;
    }
    return null;
  }
}
