import 'package:http/http.dart' as http;
import 'dart:convert';

class UpdateService {
  // هتحط هنا رابط الـ version.json على GitHub
  static const String VERSION_URL =
      'https://raw.githubusercontent.com/alaarafeek5522-ai/securetest/main/version.json';
  static const String CURRENT_VERSION = '1.0.0';

  static Future<UpdateResult?> checkUpdate() async {
    try {
      final res = await http.get(Uri.parse(VERSION_URL))
          .timeout(const Duration(seconds: 5));
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        final latest = data['version'] as String;
        final downloadUrl = data['download_url'] as String;
        final forceUpdate = data['force_update'] as bool? ?? false;
        final message = data['message'] as String? ?? 'يوجد تحديث جديد';

        if (_isNewer(latest, CURRENT_VERSION)) {
          return UpdateResult(
            latestVersion: latest,
            downloadUrl: downloadUrl,
            forceUpdate: forceUpdate,
            message: message,
          );
        }
      }
    } catch (_) {}
    return null;
  }

  static bool _isNewer(String latest, String current) {
    final l = latest.split('.').map(int.parse).toList();
    final c = current.split('.').map(int.parse).toList();
    for (int i = 0; i < 3; i++) {
      if (l[i] > c[i]) return true;
      if (l[i] < c[i]) return false;
    }
    return false;
  }
}

class UpdateResult {
  final String latestVersion;
  final String downloadUrl;
  final bool forceUpdate;
  final String message;

  UpdateResult({
    required this.latestVersion,
    required this.downloadUrl,
    required this.forceUpdate,
    required this.message,
  });
}
