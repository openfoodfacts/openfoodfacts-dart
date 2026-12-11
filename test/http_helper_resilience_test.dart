import 'dart:async';
import 'dart:math';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:test/test.dart';

class _TestHttpHelper extends HttpHelper {
  _TestHttpHelper({super.httpClient, super.retryDelay, super.random})
    : super.internal();
}

void main() {
  late Duration savedRequestTimeout;
  late Duration savedMultipartTimeout;
  late int savedMaxRetries;
  late Duration savedRetryBaseDelay;
  late Duration savedRetryMaxDelay;
  late HttpHelper savedHttpHelper;

  setUp(() {
    OpenFoodAPIConfiguration.userAgent = UserAgent(
      name: 'openfoodfacts-dart-test',
      version: '1.0.0',
    );
    savedRequestTimeout = OpenFoodAPIConfiguration.defaultRequestTimeout;
    savedMultipartTimeout =
        OpenFoodAPIConfiguration.defaultMultipartRequestTimeout;
    savedMaxRetries = OpenFoodAPIConfiguration.defaultGetMaxRetries;
    savedRetryBaseDelay = OpenFoodAPIConfiguration.defaultRetryBaseDelay;
    savedRetryMaxDelay = OpenFoodAPIConfiguration.defaultRetryMaxDelay;
    savedHttpHelper = HttpHelper.instance;
    getProductTooManyRequestsManager.reset();
  });

  tearDown(() {
    OpenFoodAPIConfiguration.defaultRequestTimeout = savedRequestTimeout;
    OpenFoodAPIConfiguration.defaultMultipartRequestTimeout =
        savedMultipartTimeout;
    OpenFoodAPIConfiguration.defaultGetMaxRetries = savedMaxRetries;
    OpenFoodAPIConfiguration.defaultRetryBaseDelay = savedRetryBaseDelay;
    OpenFoodAPIConfiguration.defaultRetryMaxDelay = savedRetryMaxDelay;
    HttpHelper.instance = savedHttpHelper;
    getProductTooManyRequestsManager.reset();
  });

  group('OpenFoodAPIConfiguration defaults', () {
    test(
      'multipart timeout default is longer than standard request timeout',
      () {
        expect(
          OpenFoodAPIConfiguration.defaultMultipartRequestTimeout,
          greaterThan(OpenFoodAPIConfiguration.defaultRequestTimeout),
        );
        expect(OpenFoodAPIConfiguration.defaultGetMaxRetries, greaterThan(0));
      },
    );
  });

  group('HttpHelper timeouts', () {
    final Uri uri = Uri.parse(
      'https://world.openfoodfacts.org/api/v3/product/123',
    );

    test(
      'doGetRequest times out using configured defaultRequestTimeout',
      () async {
        OpenFoodAPIConfiguration.defaultRequestTimeout = const Duration(
          milliseconds: 30,
        );
        OpenFoodAPIConfiguration.defaultGetMaxRetries = 0;

        final _TestHttpHelper helper = _TestHttpHelper(
          httpClient: MockClient((http.Request request) async {
            await Future<void>.delayed(const Duration(milliseconds: 200));
            return http.Response('{}', 200);
          }),
        );

        await expectLater(
          helper.doGetRequest(uri, uriHelper: uriHelperFoodProd),
          throwsA(isA<TimeoutException>()),
        );
      },
    );

    test('doPostRequest times out and does not retry', () async {
      int attempts = 0;
      OpenFoodAPIConfiguration.defaultRequestTimeout = const Duration(
        milliseconds: 30,
      );

      final _TestHttpHelper helper = _TestHttpHelper(
        httpClient: MockClient((http.Request request) async {
          attempts++;
          await Future<void>.delayed(const Duration(milliseconds: 200));
          return http.Response('{}', 200);
        }),
      );

      await expectLater(
        helper.doPostRequest(
          uri,
          <String, String>{'key': 'val'},
          null,
          uriHelper: uriHelperFoodProd,
          addCredentialsToBody: false,
        ),
        throwsA(isA<TimeoutException>()),
      );
      expect(attempts, 1);
    });

    test('doPutRequest, doPatchRequest, doDeleteRequest, doPostJsonRequest time out without retrying', () async {
      int attempts = 0;
      OpenFoodAPIConfiguration.defaultRequestTimeout = const Duration(
        milliseconds: 25,
      );

      final _TestHttpHelper helper = _TestHttpHelper(
        httpClient: MockClient((http.Request request) async {
          attempts++;
          await Future<void>.delayed(const Duration(milliseconds: 150));
          return http.Response('{}', 200);
        }),
      );

      await expectLater(
        helper.doPutRequest(uri, '{}', uriHelper: uriHelperFoodProd),
        throwsA(isA<TimeoutException>()),
      );
      await expectLater(
        helper.doPatchRequest(
          uri,
          <String, dynamic>{'a': 'b'},
          null,
          uriHelper: uriHelperFoodProd,
        ),
        throwsA(isA<TimeoutException>()),
      );
      await expectLater(
        helper.doDeleteRequest(uri, uriHelper: uriHelperFoodProd),
        throwsA(isA<TimeoutException>()),
      );
      await expectLater(
        helper.doPostJsonRequest(
          uri,
          '{}',
          uriHelper: uriHelperFoodProd,
          bearerToken: 'token',
        ),
        throwsA(isA<TimeoutException>()),
      );
      expect(attempts, 4);
    });

    test('doMultipartRequest uses defaultMultipartRequestTimeout and does not retry', () async {
      int attempts = 0;
      OpenFoodAPIConfiguration.defaultRequestTimeout = const Duration(
        milliseconds: 10,
      );
      OpenFoodAPIConfiguration.defaultMultipartRequestTimeout = const Duration(
        milliseconds: 150,
      );

      final _TestHttpHelper helper = _TestHttpHelper(
        httpClient: MockClient.streaming((
          http.BaseRequest request,
          http.ByteStream bodyStream,
        ) async {
          attempts++;
          await Future<void>.delayed(const Duration(milliseconds: 50));
          return http.StreamedResponse(
            Stream<List<int>>.value('{"status":1}'.codeUnits),
            200,
          );
        }),
      );

      // Should succeed because multipart timeout (150ms) > delay (50ms) > standard timeout (10ms)
      final Status status = await helper.doMultipartRequest(
        uri,
        <String, String>{'code': '123'},
        uriHelper: uriHelperFoodProd,
      );
      expect(status.status, 1);
      expect(attempts, 1);

      // Now verify multipart timeout triggers when exceeded without retry
      OpenFoodAPIConfiguration.defaultMultipartRequestTimeout = const Duration(
        milliseconds: 20,
      );
      await expectLater(
        helper.doMultipartRequest(uri, <String, String>{
          'code': '123',
        }, uriHelper: uriHelperFoodProd),
        throwsA(isA<TimeoutException>()),
      );
      expect(attempts, 2);
    });
  });

  group('HttpHelper bounded GET retries', () {
    final Uri uri = Uri.parse(
      'https://world.openfoodfacts.org/api/v3/product/123',
    );

    test('retries transient 502/503/504 responses and succeeds', () async {
      int attempts = 0;
      final List<Duration> recordedDelays = <Duration>[];
      final List<int> statusCodes = <int>[502, 503, 200];

      final _TestHttpHelper helper = _TestHttpHelper(
        httpClient: MockClient((http.Request request) async {
          final int code = statusCodes[attempts++];
          return http.Response('{"ok":true}', code);
        }),
        retryDelay: (Duration delay) async {
          recordedDelays.add(delay);
        },
        random: Random(0),
      );

      final http.Response response = await helper.doGetRequest(
        uri,
        uriHelper: uriHelperFoodProd,
        maxRetries: 2,
      );

      expect(response.statusCode, 200);
      expect(attempts, 3);
      expect(recordedDelays.length, 2);
      expect(
        recordedDelays[0],
        greaterThanOrEqualTo(const Duration(milliseconds: 500)),
      );
      expect(
        recordedDelays[1],
        greaterThanOrEqualTo(const Duration(milliseconds: 1000)),
      );
    });

    test('retries TimeoutException up to maxRetries then rethrows', () async {
      int attempts = 0;
      final List<Duration> recordedDelays = <Duration>[];

      final _TestHttpHelper helper = _TestHttpHelper(
        httpClient: MockClient((http.Request request) async {
          attempts++;
          await Future<void>.delayed(const Duration(milliseconds: 100));
          return http.Response('{}', 200);
        }),
        retryDelay: (Duration delay) async {
          recordedDelays.add(delay);
        },
        random: Random(0),
      );

      await expectLater(
        helper.doGetRequest(
          uri,
          uriHelper: uriHelperFoodProd,
          timeout: const Duration(milliseconds: 20),
          maxRetries: 2,
        ),
        throwsA(isA<TimeoutException>()),
      );

      expect(attempts, 3);
      expect(recordedDelays.length, 2);
    });

    test('retries HTTP 429 honoring Retry-After seconds header and caps at defaultRetryMaxDelay', () async {
      int attempts = 0;
      final List<Duration> recordedDelays = <Duration>[];
      OpenFoodAPIConfiguration.defaultRetryMaxDelay = const Duration(
        seconds: 5,
      );

      final _TestHttpHelper helper = _TestHttpHelper(
        httpClient: MockClient((http.Request request) async {
          attempts++;
          if (attempts == 1) {
            return http.Response(
              'Too Many Requests',
              429,
              headers: <String, String>{'retry-after': '2'},
            );
          }
          if (attempts == 2) {
            return http.Response(
              'Too Many Requests',
              429,
              headers: <String, String>{'retry-after': '120'},
            );
          }
          return http.Response('{"status":1}', 200);
        }),
        retryDelay: (Duration delay) async {
          recordedDelays.add(delay);
        },
      );

      final http.Response response = await helper.doGetRequest(
        uri,
        uriHelper: uriHelperFoodProd,
        maxRetries: 2,
      );

      expect(response.statusCode, 200);
      expect(attempts, 3);
      expect(recordedDelays, <Duration>[
        const Duration(seconds: 2),
        const Duration(seconds: 5),
      ]);
    });

    test(
      'stops retrying after maxRetries and returns last 504 response',
      () async {
        int attempts = 0;
        final _TestHttpHelper helper = _TestHttpHelper(
          httpClient: MockClient((http.Request request) async {
            attempts++;
            return http.Response('Gateway Timeout', 504);
          }),
          retryDelay: (Duration delay) async {},
        );

        final http.Response response = await helper.doGetRequest(
          uri,
          uriHelper: uriHelperFoodProd,
          maxRetries: 2,
        );

        expect(response.statusCode, 504);
        expect(attempts, 3);
      },
    );

    test('does not retry non-idempotent POST on HTTP 503 or 429', () async {
      int attempts = 0;
      final _TestHttpHelper helper = _TestHttpHelper(
        httpClient: MockClient((http.Request request) async {
          attempts++;
          return http.Response('Service Unavailable', 503);
        }),
        retryDelay: (Duration delay) async {},
      );

      final http.Response response = await helper.doPostRequest(
        uri,
        <String, String>{'a': 'b'},
        null,
        uriHelper: uriHelperFoodProd,
        addCredentialsToBody: false,
      );

      expect(response.statusCode, 503);
      expect(attempts, 1);
    });
  });

  group('TooManyRequestsException and getProductTooManyRequestsManager', () {
    test(
      'TooManyRequestsException.check throws on HTTP 429 regardless of body',
      () {
        expect(
          () => TooManyRequestsException.check(
            http.Response('<html><body>Rate limited</body></html>', 429),
          ),
          throwsA(isA<TooManyRequestsException>()),
        );
        expect(
          () => TooManyRequestsException.check(http.Response('', 429)),
          throwsA(isA<TooManyRequestsException>()),
        );
      },
    );

    test('TooManyRequestsException.check still throws on legacy HTML body prefix', () {
      const String legacyBody =
          '<!DOCTYPE html><html><head><meta name="robots" content="noindex"></head><body><h1>TOO MANY REQUESTS</h1></body></html>';
      expect(
        () => TooManyRequestsException.check(http.Response(legacyBody, 200)),
        throwsA(isA<TooManyRequestsException>()),
      );
    });

    test('TooManyRequestsException.check does not throw on 200 or 404', () {
      expect(
        () =>
            TooManyRequestsException.check(http.Response('{"status":1}', 200)),
        returnsNormally,
      );
      expect(
        () => TooManyRequestsException.check(http.Response('Not Found', 404)),
        returnsNormally,
      );
    });

    test('getProductString invokes getProductTooManyRequestsManager and throws TooManyRequestsException on 429', () async {
      OpenFoodAPIConfiguration.defaultGetMaxRetries = 0;
      HttpHelper.instance = _TestHttpHelper(
        httpClient: MockClient((http.Request request) async {
          return http.Response('<html><body>429</body></html>', 429);
        }),
      );

      expect(getProductTooManyRequestsManager.requestCount, 0);

      await expectLater(
        OpenFoodAPIClient.getProductString(
          ProductQueryConfiguration(
            '3017620422003',
            version: ProductQueryVersion.v3,
          ),
        ),
        throwsA(isA<TooManyRequestsException>()),
      );

      expect(getProductTooManyRequestsManager.requestCount, 1);
    });
  });
}
