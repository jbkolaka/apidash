class WorkspaceResponse {
  const WorkspaceResponse({
    required this.statusCode,
    required this.statusMessage,
    required this.timeMs,
    required this.size,
    required this.body,
    required this.headers,
  });

  final int statusCode;
  final String statusMessage;
  final int timeMs;
  final String size;
  final String body;
  final Map<String, String> headers;

  String get statusLabel => '$statusCode $statusMessage';
}

