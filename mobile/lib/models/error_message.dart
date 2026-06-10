class ErrorMessage {
  final String id;
  final String errorCode;
  final String errorText;
  final String meaning;
  final String cause;
  final String tip;
  final String language;

  const ErrorMessage({
    required this.id,
    required this.errorCode,
    required this.errorText,
    required this.meaning,
    required this.cause,
    required this.tip,
    required this.language,
  });
}
