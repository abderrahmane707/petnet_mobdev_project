import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:url_launcher/url_launcher.dart';

Future<ReturnResult> callNumber(String phone) async {
  final cleaned = phone.replaceAll(RegExp(r'[^0-9+]'), '');
  if (cleaned.isEmpty) {
    return const ReturnResult.fail('Could not open the dialer');
  }

  try {
    final launched = await launchUrl(
      Uri.parse('tel:$cleaned'),
      mode: LaunchMode.externalApplication,
    );
    if (!launched) {
      return const ReturnResult.fail('Could not open the dialer');
    }
    return const ReturnResult.ok();
  } catch (_) {
    return const ReturnResult.fail('Could not open the dialer');
  }
}

/// Opens the mail app with a new message to [to].
Future<ReturnResult> sendEmail(String to, {String subject = ''}) async {
  try {
    final launched = await launchUrl(
      // Built by hand: queryParameters would show spaces as "+".
      Uri.parse('mailto:$to?subject=${Uri.encodeComponent(subject)}'),
      mode: LaunchMode.externalApplication,
    );
    if (!launched) return const ReturnResult.fail('Could not open an email app');
    return const ReturnResult.ok();
  } catch (_) {
    return const ReturnResult.fail('Could not open an email app');
  }
}

Future<ReturnResult> openWhatsApp(String phone) async {
  final digits = phone.replaceAll(RegExp(r'\D'), '');
  if (digits.isEmpty) {
    return const ReturnResult.fail('Could not open WhatsApp');
  }

  final international =
      digits.startsWith('0') ? '213${digits.substring(1)}' : digits;

  try {
    final launched = await launchUrl(
      Uri.parse('https://wa.me/$international'),
      mode: LaunchMode.externalApplication,
    );
    if (!launched) {
      return const ReturnResult.fail('Could not open WhatsApp');
    }
    return const ReturnResult.ok();
  } catch (_) {
    return const ReturnResult.fail('Could not open WhatsApp');
  }
}
