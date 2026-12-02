sealed class ApiResult<T> {
  const ApiResult();
}

final class ApiSuccess<T> extends ApiResult<T> {
  const ApiSuccess({required this.data, this.message = ''});

  final T data;
  final String message;
}

final class ApiError<T> extends ApiResult<T> {
  const ApiError({
    required this.message,
    this.statusCode,
    this.code,
    this.fieldErrors = const {},
    this.isNetworkError = false,
  });

  final String message;
  final int? statusCode;
  final String? code;
  final Map<String, List<String>> fieldErrors;
  final bool isNetworkError;
}
