import 'package:url_launcher/url_launcher.dart';

class LaunchHelper {
  LaunchHelper._();

  static Future<void> email(String address) async {
    final uri = Uri.parse('mailto:$address');
    await launchUrl(uri);
  }

  static Future<void> phone(String number) async {
    final uri = Uri(scheme: 'tel', path: number);
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  /// Opens a WhatsApp chat with this number (wa.me link).
  /// Strips spaces/dashes/parens; keeps leading + and digits.
  static Future<void> whatsapp(String number, {String message = ''}) async {
    final digits =
        number.replaceAll(RegExp(r'[^\d+]'), '').replaceFirst('+', '');
    final query =
        message.isEmpty ? '' : '?text=${Uri.encodeComponent(message)}';
    final uri = Uri.parse('https://wa.me/$digits$query');
    await launchUrl(uri, webOnlyWindowName: '_blank');
  }

  static Future<void> url(String link) async {
    final uri = Uri.parse(link);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, webOnlyWindowName: '_blank');
    }
  }
}
