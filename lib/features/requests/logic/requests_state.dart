import '../data/models/request_item.dart';

enum RequestsStatus { loading, done, error }

class RequestsState {
  final RequestsStatus status;
  final List<RequestItem> received;
  final List<RequestItem> sent;
  final String message;

  const RequestsState({
    required this.status,
    this.received = const [],
    this.sent = const [],
    this.message = '',
  });

  const RequestsState.loading() : this(status: RequestsStatus.loading);
}