import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:http/http.dart' as http;
import 'package:meta/meta.dart';
import 'package:path/path.dart';

import '../model/status.dart';
import '../model/user.dart';
import 'open_food_api_configuration.dart';
import 'uri_helper.dart';
import 'uri_reader.dart';

/// General functions for sending http requests (post, get, multipart, ...)
class HttpHelper {
  /// Gets the instance
  static HttpHelper get instance => _instance ??= HttpHelper.internal();
  static HttpHelper? _instance;

  @visibleForTesting
  static set instance(HttpHelper value) => _instance = value;

  factory HttpHelper() => instance;

  @protected
  /// A protected constructor to allow subclasses to create themselves.
  HttpHelper.internal({
    http.Client? httpClient,
    Future<void> Function(Duration)? retryDelay,
    Random? random,
  }) : // ignore: prefer_initializing_formals
       _httpClient = httpClient,
       // ignore: prefer_initializing_formals
       _retryDelay = retryDelay,
       _random = random ?? Random();

  final http.Client? _httpClient;
  final Future<void> Function(Duration)? _retryDelay;
  final Random _random;

  static const Set<int> _retryableGetStatusCodes = <int>{429, 502, 503, 504};

  static const String FROM = 'anonymous';

  /// Adds user agent data to parameters, for statistics purpose
  static Map<String, dynamic> addUserAgentParameters(
    Map<String, dynamic>? map,
  ) {
    if (OpenFoodAPIConfiguration.userAgent == null) {
      throw Exception('A User-Agent must be set before calling this method');
    }
    map ??= <String, dynamic>{};
    map['app_name'] = OpenFoodAPIConfiguration.userAgent!.name;

    if (OpenFoodAPIConfiguration.userAgent?.version != null) {
      map['app_version'] = OpenFoodAPIConfiguration.userAgent!.version!;
    }
    if (OpenFoodAPIConfiguration.uuid != null) {
      map['app_uuid'] = OpenFoodAPIConfiguration.uuid!;
    }
    if (OpenFoodAPIConfiguration.userAgent?.system != null) {
      map['app_platform'] = OpenFoodAPIConfiguration.userAgent?.system ?? '';
    }
    if (OpenFoodAPIConfiguration.userAgent?.comment != null) {
      map['comment'] = OpenFoodAPIConfiguration.userAgent?.comment ?? '';
    }

    return map;
  }

  /// Send a http get request to the specified uri.
  ///
  /// The data of the request (if any) has to be provided as parameter within
  /// the uri.
  ///
  /// Automatically retries transient [TimeoutException], HTTP 429 (honoring
  /// `Retry-After` when present), and HTTP 502/503/504 responses up to
  /// [maxRetries] times with bounded exponential backoff.
  Future<http.Response> doGetRequest(
    Uri uri, {
    User? user,
    required UriHelper uriHelper,
    String? bearerToken,
    bool addCookiesToHeader = false,
    bool addCredentialsToHeader = false,
    Duration? timeout,
    int? maxRetries,
  }) async {
    final Duration effectiveTimeout =
        timeout ?? OpenFoodAPIConfiguration.defaultRequestTimeout;
    final int effectiveMaxRetries = max(
      0,
      maxRetries ?? OpenFoodAPIConfiguration.defaultGetMaxRetries,
    );
    final Map<String, String>? headers = _buildHeaders(
      user: user,
      uriHelper: uriHelper,
      addCredentialsToHeader: addCredentialsToHeader,
      bearerToken: bearerToken,
      addCookieToHeader: addCookiesToHeader,
    );

    for (int attempt = 0; ; attempt++) {
      try {
        final http.Response response = await _executeGet(
          uri,
          headers: headers,
        ).timeout(effectiveTimeout);
        if (attempt < effectiveMaxRetries &&
            _retryableGetStatusCodes.contains(response.statusCode)) {
          final Duration delay = _computeRetryDelay(
            attempt,
            response: response,
          );
          await _sleep(delay);
          continue;
        }
        return response;
      } on TimeoutException {
        if (attempt >= effectiveMaxRetries) {
          rethrow;
        }
        final Duration delay = _computeRetryDelay(attempt);
        await _sleep(delay);
      }
    }
  }

  Future<http.Response> _executeGet(Uri uri, {Map<String, String>? headers}) =>
      _httpClient != null
      ? _httpClient.get(uri, headers: headers)
      : http.get(uri, headers: headers);

  Future<http.Response> _executePost(
    Uri uri, {
    Map<String, String>? headers,
    Object? body,
  }) => _httpClient != null
      ? _httpClient.post(uri, headers: headers, body: body)
      : http.post(uri, headers: headers, body: body);

  Future<http.Response> _executeDelete(
    Uri uri, {
    Map<String, String>? headers,
  }) => _httpClient != null
      ? _httpClient.delete(uri, headers: headers)
      : http.delete(uri, headers: headers);

  Future<http.Response> _executePut(
    Uri uri, {
    Map<String, String>? headers,
    Object? body,
  }) => _httpClient != null
      ? _httpClient.put(uri, headers: headers, body: body)
      : http.put(uri, headers: headers, body: body);

  Future<http.Response> _executePatch(
    Uri uri, {
    Map<String, String>? headers,
    Object? body,
  }) => _httpClient != null
      ? _httpClient.patch(uri, headers: headers, body: body)
      : http.patch(uri, headers: headers, body: body);

  Future<http.StreamedResponse> _executeSend(http.BaseRequest request) =>
      _httpClient != null ? _httpClient.send(request) : request.send();

  Future<void> _sleep(Duration delay) {
    if (_retryDelay != null) {
      return _retryDelay(delay);
    }
    return Future<void>.delayed(delay);
  }

  Duration _computeRetryDelay(int attempt, {http.Response? response}) {
    final Duration maxDelay = OpenFoodAPIConfiguration.defaultRetryMaxDelay;
    if (response != null && response.statusCode == 429) {
      final Duration? retryAfter = _parseRetryAfter(
        response.headers['retry-after'],
      );
      if (retryAfter != null) {
        if (retryAfter <= Duration.zero) {
          return Duration.zero;
        }
        return retryAfter > maxDelay ? maxDelay : retryAfter;
      }
    }
    final int baseMs =
        OpenFoodAPIConfiguration.defaultRetryBaseDelay.inMilliseconds;
    final int maxMs = maxDelay.inMilliseconds;
    if (baseMs <= 0 || maxMs <= 0) {
      return Duration.zero;
    }
    final int expMs = min(maxMs, baseMs * (1 << attempt));
    final int jitterMs = expMs > 0 ? _random.nextInt(max(1, expMs ~/ 4)) : 0;
    return Duration(milliseconds: min(maxMs, expMs + jitterMs));
  }

  static Duration? _parseRetryAfter(String? headerValue) {
    if (headerValue == null) {
      return null;
    }
    final String trimmed = headerValue.trim();
    if (trimmed.isEmpty) {
      return null;
    }
    final int? seconds = int.tryParse(trimmed);
    if (seconds != null) {
      return Duration(seconds: seconds);
    }
    final DateTime? date = _parseHttpDate(trimmed);
    if (date != null) {
      return date.difference(DateTime.now().toUtc());
    }
    return null;
  }

  /// Parses an RFC 1123 HTTP date string (e.g. `Wed, 21 Oct 2015 07:28:00 GMT`)
  /// without depending on `dart:io` so web targets remain supported.
  static DateTime? _parseHttpDate(String input) {
    const Map<String, int> months = <String, int>{
      'jan': 1,
      'feb': 2,
      'mar': 3,
      'apr': 4,
      'may': 5,
      'jun': 6,
      'jul': 7,
      'aug': 8,
      'sep': 9,
      'oct': 10,
      'nov': 11,
      'dec': 12,
    };
    final RegExp rfc1123 = RegExp(
      r'^[A-Za-z]{3},\s+(\d{1,2})\s+([A-Za-z]{3})\s+(\d{4})\s+(\d{2}):(\d{2}):(\d{2})\s+GMT$',
    );
    final RegExpMatch? match = rfc1123.firstMatch(input);
    if (match == null) {
      return null;
    }
    final int? day = int.tryParse(match.group(1)!);
    final int? month = months[match.group(2)!.toLowerCase()];
    final int? year = int.tryParse(match.group(3)!);
    final int? hour = int.tryParse(match.group(4)!);
    final int? minute = int.tryParse(match.group(5)!);
    final int? second = int.tryParse(match.group(6)!);
    if (day == null ||
        month == null ||
        year == null ||
        hour == null ||
        minute == null ||
        second == null) {
      return null;
    }
    return DateTime.utc(year, month, day, hour, minute, second);
  }

  /// Send a http post request to the specified uri.
  ///
  /// The data / body of the request has to be provided as map. (key, value)
  /// The result of the request will be returned as string.
  ///
  /// [addCredentialsToBody] should be only use for Robotoff,
  /// See: https://github.com/openfoodfacts/openfoodfacts-dart/issues/553#issuecomment-1269810032
  /// When using [addCredentialsToBody], a user (or global user) is needed;
  /// this blocks test-mode authentication.
  Future<http.Response> doPostRequest(
    Uri uri,
    Map<String, String> body,
    User? user, {
    required UriHelper uriHelper,
    required bool addCredentialsToBody,
    bool addCredentialsToHeader = false,
    Duration? timeout,
  }) async {
    if (addCredentialsToBody) {
      if (user != null) {
        body.addAll(user.toData());
      }
    }

    return _executePost(
      uri,
      headers: _buildHeaders(
        user: user,
        uriHelper: uriHelper,
        addCredentialsToHeader: addCredentialsToHeader,
      ),
      body: addUserAgentParameters(body),
    ).timeout(timeout ?? OpenFoodAPIConfiguration.defaultRequestTimeout);
  }

  /// Sends an http DELETE request to the specified uri.
  Future<http.Response> doDeleteRequest(
    Uri uri, {
    User? user,
    required UriHelper uriHelper,
    String? bearerToken,
    Duration? timeout,
  }) async => _executeDelete(
    uri,
    headers: _buildHeaders(
      user: user,
      uriHelper: uriHelper,
      addCredentialsToHeader: false,
      bearerToken: bearerToken,
    ),
  ).timeout(timeout ?? OpenFoodAPIConfiguration.defaultRequestTimeout);

  /// Sends an http PUT request to the specified uri.
  Future<http.Response> doPutRequest(
    Uri uri,
    String jsonBody, {
    User? user,
    required UriHelper uriHelper,
    String? bearerToken,
    Duration? timeout,
  }) async => _executePut(
    uri,
    headers: _buildHeaders(
      user: user,
      uriHelper: uriHelper,
      addCredentialsToHeader: false,
      bearerToken: bearerToken,
    ),
    body: jsonBody,
  ).timeout(timeout ?? OpenFoodAPIConfiguration.defaultRequestTimeout);

  /// Sends an http POST request to the specified uri with a JSON body.
  Future<http.Response> doPostJsonRequest(
    Uri uri,
    String jsonBody, {
    required UriHelper uriHelper,
    required String bearerToken,
    Duration? timeout,
  }) async => _executePost(
    uri,
    headers: _getBearerHeader(bearerToken),
    body: jsonBody,
  ).timeout(timeout ?? OpenFoodAPIConfiguration.defaultRequestTimeout);

  static const String userInfoForTest = 'off:off';

  /// Send a http PATCH request to the specified uri.
  ///
  /// The data / body of the request has to be provided as map. (key, value)
  /// The result of the request will be returned as string.
  Future<http.Response> doPatchRequest(
    Uri uri,
    Map<String, dynamic> body,
    User? user, {
    required UriHelper uriHelper,
    String? bearerToken,
    bool addUserAgentParameters = true,
    Duration? timeout,
  }) async => _executePatch(
    uri,
    headers: _buildHeaders(
      user: user,
      uriHelper: uriHelper,
      addCredentialsToHeader: false,
      bearerToken: bearerToken,
    ),
    body: jsonEncode(
      addUserAgentParameters ? HttpHelper.addUserAgentParameters(body) : body,
    ),
  ).timeout(timeout ?? OpenFoodAPIConfiguration.defaultRequestTimeout);

  /// Send a multipart post request to the specified uri.
  /// The data / body of the request has to be provided as map. (key, value)
  /// The files to send have to be provided as map containing the source file uri.
  /// As result a json object of the "type" Status is expected.
  Future<Status> doMultipartRequest(
    Uri uri,
    Map<String, String> body, {
    Map<String, Uri>? files,
    User? user,
    required UriHelper uriHelper,
    Duration? timeout,
  }) async {
    final Duration effectiveTimeout =
        timeout ?? OpenFoodAPIConfiguration.defaultMultipartRequestTimeout;
    var request = http.MultipartRequest('POST', uri);

    request.headers.addAll(
      _buildHeaders(
        user: user,
        uriHelper: uriHelper,
        addCredentialsToHeader: false,
      ) as Map<String, String>,
    );

    request.headers.addAll({'Content-Type': 'multipart/form-data'});
    addUserAgentParameters(body);
    request.fields.addAll(body);
    if (user != null) {
      request.fields.addAll(user.toData());
    }

    // add all file entries to the request
    if (files != null) {
      for (MapEntry<String, Uri> entry in files.entries) {
        List<int> fileBytes = await UriReader.instance.readAsBytes(entry.value);
        var multipartFile = http.MultipartFile.fromBytes(
          entry.key,
          fileBytes,
          filename: basename(entry.value.toString()),
        );
        request.files.add(multipartFile);
      }
    }

    // get the response status
    http.StreamedResponse response = await _executeSend(request)
        .timeout(effectiveTimeout);

    if (response.statusCode == 200) {
      String responseBody = await extractResponseAsString(response)
          .timeout(effectiveTimeout);
      try {
        return Status.fromJson(jsonDecode(responseBody));
      } catch (e) {
        //When the server returns html instead of JSON
        return Status(status: 200, body: responseBody);
      }
    } else {
      return Status(status: response.statusCode, error: response.reasonPhrase);
    }
  }

  Future<String> extractResponseAsString(http.StreamedResponse response) async {
    final Completer<String> completer = Completer<String>();
    final StringBuffer contents = StringBuffer();
    response.stream.transform(utf8.decoder).listen((data) {
      contents.write(data);
    }, onDone: () => completer.complete(contents.toString()));
    return completer.future;
  }

  /// Returns the request headers.
  ///
  /// Note: [addCredentialsToHeader] and [isTestModeActive] exclude each other.
  Map<String, String>? _getBearerHeader(String bearerToken) => <String, String>{
    'Authorization': 'Bearer $bearerToken',
    'Content-Type': 'application/json',
  };

  /// Returns the request headers.
  ///
  /// Note: [addCredentialsToHeader] and [isTestModeActive] exclude each other.
  Map<String, String>? _buildHeaders({
    User? user,
    required UriHelper uriHelper,
    required bool addCredentialsToHeader,
    String? bearerToken,
    bool addCookieToHeader = false,
  }) {
    if (bearerToken != null) {
      return _getBearerHeader(bearerToken);
    }

    Map<String, String>? headers = {};

    if (OpenFoodAPIConfiguration.userAgent == null) {
      throw Exception('A User-Agent must be set before calling this method');
    }

    headers.addAll({
      'Accept': 'application/json',
      if (!UriReader.instance.isWeb)
        'User-Agent': OpenFoodAPIConfiguration.userAgent!.toValueString(),
      if (!UriReader.instance.isWeb)
        'From': _getSafeString(
          OpenFoodAPIConfiguration.getUser(user)?.userId ?? FROM,
        ),
    });

    final bool isTestModeActive = uriHelper.isTestMode;
    if (isTestModeActive && !addCredentialsToHeader) {
      var token = 'Basic ${base64Encode(utf8.encode(userInfoForTest))}';
      headers.addAll({'Authorization': token});
    }

    if (addCredentialsToHeader) {
      final User? myUser = OpenFoodAPIConfiguration.getUser(user);
      if (myUser != null) {
        final String userId = myUser.userId;
        final String password = myUser.password;
        var token = 'Basic ${base64Encode(utf8.encode('$userId:$password'))}';
        headers.addAll({'Authorization': token});
      }
    }
    if (addCookieToHeader && user?.cookie != null) {
      headers['Cookie'] = user!.cookie!;
    }

    return headers;
  }

  /// "Normal" json.decode, with an additional "html" exception.
  ///
  /// Typically, when the OFF server is not happy, it returns an html page.
  /// With this method we display the html page title instead of just a
  /// "it's not a json" exception.
  dynamic jsonDecode(String string) {
    try {
      return json.decode(string);
    } catch (e) {
      if (string.startsWith('<html>')) {
        throw Exception('JSON expected, html found: ${string.split('\n')[1]}');
      }
      if (string.startsWith('<h1>Software error:</h1>')) {
        throw Exception(
          'JSON expected, software error found: ${string.split('\n')[1]}',
        );
      }
      if (string.startsWith('<!DOCTYPE html>')) {
        const String titleOpen = '<title>';
        const String titleClose = '</title>';
        int pos1 = string.indexOf(titleOpen);
        if (pos1 >= 0) {
          pos1 += titleOpen.length;
          final int pos2 = string.indexOf(titleClose);
          if (pos2 >= 0 && pos1 < pos2) {
            throw Exception(
              'JSON expected, server error found: ${string.substring(pos1, pos2)}',
            );
          }
        }
      }
      rethrow;
    }
  }

  /// json.decode, with utf8 conversion and additional "html" exception.
  dynamic jsonDecodeUtf8(http.Response response) =>
      jsonDecode(utf8.decode(response.bodyBytes));

  /// Returns true if the [input] string is ISO-8859-1 encoded.
  static bool _isIso88591(String input) {
    try {
      latin1.encode(input);
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Returns the [input] string if ISO-8859-1 encoded, or a safer version of it
  ///
  /// Used for HTTP headers, that do not accept any other charset.
  /// Here instead of encoding systematically, we keep ISO-8859-1 inputs and
  /// only encode the other "problematic" inputs.
  /// cf. https://github.com/openfoodfacts/openfoodfacts-dart/issues/829
  static String _getSafeString(String input) {
    if (_isIso88591(input)) {
      return input;
    }
    return base64Encode(utf8.encode(input));
  }

  /// Returns the probable media type associated to that filename.
  http.MediaType? imagineMediaType(String filename) {
    String ext = extension(filename);
    if (ext.isEmpty) {
      return null;
    }
    ext = ext.substring(1).toLowerCase();
    switch (ext) {
      case 'jpg':
      case 'jpeg':
        return http.MediaType('image', 'jpeg');
      case 'png':
        return http.MediaType('image', 'png');
      case 'webp':
        return http.MediaType('image', 'webp');
    }
    return null;
  }
}
