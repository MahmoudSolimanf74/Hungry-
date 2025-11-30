class ApiError {
  final int? statusCode;
  final String message;

  ApiError({this.statusCode, required this.message});

  @override
  String toString() {
    return "the code is : $statusCode , the errormassage is : $message";
  }
}
