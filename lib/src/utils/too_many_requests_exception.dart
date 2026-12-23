import 'package:http/http.dart';

/// Exception when the server returns "Too many requests".
class TooManyRequestsException implements Exception {
  const TooManyRequestsException();

  /// Start of the response body when the server received too many requests.
  static const String _tooManyRequestsError =
      '<!DOCTYPE html><html><head><meta name="robots" content="noindex"></head><body><h1>TOO MANY REQUESTS</h1>';

  static void check(Response response) {
    if (response.statusCode == 429 ||
        response.body.startsWith(_tooManyRequestsError)) {
      throw const TooManyRequestsException();
    }
  }

  @override
  String toString() => 'Too many requests';
}
