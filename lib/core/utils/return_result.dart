class ReturnResult {
  final bool state;
  final String message;

  const ReturnResult({required this.state, this.message = ''});

  const ReturnResult.ok([this.message = '']) : state = true;

  const ReturnResult.fail(this.message) : state = false;
}