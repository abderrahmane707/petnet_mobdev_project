import 'message_codes.dart';

class ReturnResult {
  final bool state;
  final String message;
  final String? _code;

  const ReturnResult({required this.state, this.message = '', String? code})
      : _code = code;

  const ReturnResult.ok([this.message = ''])
      : state = true,
        _code = null;

  const ReturnResult.fail(this.message, {String? code})
      : state = false,
        _code = code;

  /// Stable code screens use to show a translated message.
  String? get code => _code ?? codeForMessage(message);
}
