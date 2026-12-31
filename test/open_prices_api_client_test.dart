import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:test/test.dart';

import 'test_constants.dart';

class _RecordedCall {
  _RecordedCall({
    required this.method,
    required this.uri,
    required this.uriHelper,
    this.bearerToken,
    this.user,
    this.body,
    this.addUserAgentParameters,
  });

  final String method;
  final Uri uri;
  final UriHelper uriHelper;
  final String? bearerToken;
  final User? user;
  final Map<String, dynamic>? body;
  final bool? addUserAgentParameters;
}

class _FakeHttpHelper extends HttpHelper {
  _FakeHttpHelper() : super.internal();

  http.Response nextResponse = http.Response('{}', 200);
  final List<_RecordedCall> calls = <_RecordedCall>[];

  _RecordedCall get lastCall => calls.last;

  @override
  Future<http.Response> doGetRequest(
    Uri uri, {
    User? user,
    required UriHelper uriHelper,
    String? bearerToken,
    bool addCookiesToHeader = false,
    bool addCredentialsToHeader = false,
  }) async {
    calls.add(
      _RecordedCall(
        method: 'GET',
        uri: uri,
        uriHelper: uriHelper,
        bearerToken: bearerToken,
        user: user,
      ),
    );
    return nextResponse;
  }

  @override
  Future<http.Response> doDeleteRequest(
    Uri uri, {
    User? user,
    required UriHelper uriHelper,
    String? bearerToken,
  }) async {
    calls.add(
      _RecordedCall(
        method: 'DELETE',
        uri: uri,
        uriHelper: uriHelper,
        bearerToken: bearerToken,
        user: user,
      ),
    );
    return nextResponse;
  }

  @override
  Future<http.Response> doPatchRequest(
    Uri uri,
    Map<String, dynamic> body,
    User? user, {
    required UriHelper uriHelper,
    String? bearerToken,
    bool addUserAgentParameters = true,
  }) async {
    calls.add(
      _RecordedCall(
        method: 'PATCH',
        uri: uri,
        uriHelper: uriHelper,
        bearerToken: bearerToken,
        user: user,
        body: body,
        addUserAgentParameters: addUserAgentParameters,
      ),
    );
    return nextResponse;
  }
}

http.Response _jsonResponse(Map<String, dynamic> body, [int statusCode = 200]) {
  return http.Response.bytes(
    utf8.encode(jsonEncode(body)),
    statusCode,
    headers: const <String, String>{'content-type': 'application/json'},
  );
}

void main() {
  late HttpHelper originalHttpHelper;
  late UserAgent? originalUserAgent;
  late _FakeHttpHelper fakeHttpHelper;

  setUp(() {
    originalHttpHelper = HttpHelper.instance;
    originalUserAgent = OpenFoodAPIConfiguration.userAgent;
    OpenFoodAPIConfiguration.userAgent = TestConstants.TEST_USER_AGENT;
    fakeHttpHelper = _FakeHttpHelper();
    HttpHelper.instance = fakeHttpHelper;
  });

  tearDown(() {
    HttpHelper.instance = originalHttpHelper;
    OpenFoodAPIConfiguration.userAgent = originalUserAgent;
  });

  group('$OpenPricesAPIClient GET', () {
    test('HTTP 200 valid JSON across GET endpoints', () async {
      fakeHttpHelper.nextResponse = _jsonResponse(<String, dynamic>{
        'user_id': 'alice/bob',
        'price_count': 42,
      });
      final MaybeError<PriceUser> userResult =
          await OpenPricesAPIClient.getUser(
            'alice/bob',
            uriHelper: uriHelperFoodTest,
          );
      expect(userResult.isError, isFalse);
      expect(userResult.value.userId, 'alice/bob');
      expect(userResult.value.priceCount, 42);
      expect(fakeHttpHelper.lastCall.uri.path, '/api/v1/users/alice%2Fbob');
      expect(fakeHttpHelper.lastCall.uriHelper, uriHelperFoodTest);
      expect(fakeHttpHelper.lastCall.bearerToken, isNull);

      fakeHttpHelper.nextResponse = _jsonResponse(<String, dynamic>{
        'items': <dynamic>[],
        'total': 0,
        'page': 1,
        'size': 10,
        'pages': 0,
      });
      final MaybeError<GetPricesResult> pricesResult =
          await OpenPricesAPIClient.getPrices(
            GetPricesParameters()
              ..pageNumber = 1
              ..pageSize = 10,
            bearerToken: 'tok-prices',
          );
      expect(pricesResult.isError, isFalse);
      expect(pricesResult.value.total, 0);
      expect(fakeHttpHelper.lastCall.uri.path, '/api/v1/prices');
      expect(fakeHttpHelper.lastCall.uri.queryParameters['page'], '1');
      expect(fakeHttpHelper.lastCall.uri.queryParameters['size'], '10');
      expect(fakeHttpHelper.lastCall.bearerToken, 'tok-prices');

      fakeHttpHelper.nextResponse = _jsonResponse(<String, dynamic>{
        'id': 7,
        'price': 2.5,
        'currency': 'EUR',
        'date': '2025-01-15',
        'owner': 'alice',
        'created': '2025-01-15T10:00:00Z',
      });
      final MaybeError<Price> priceResult = await OpenPricesAPIClient.getPrice(
        7,
      );
      expect(priceResult.isError, isFalse);
      expect(priceResult.value.id, 7);
      expect(priceResult.value.price, 2.5);
      expect(fakeHttpHelper.lastCall.uri.path, '/api/v1/prices/7');

      fakeHttpHelper.nextResponse = _jsonResponse(<String, dynamic>{
        'id': 12,
        'type': 'OSM',
        'osm_id': 999,
        'osm_type': 'NODE',
        'osm_name': 'Shop',
        'created': '2025-01-15T10:00:00Z',
      });
      final MaybeError<Location> osmLocationResult =
          await OpenPricesAPIClient.getOSMLocation(
            locationOSMId: 999,
            locationOSMType: LocationOSMType.node,
          );
      expect(osmLocationResult.isError, isFalse);
      expect(osmLocationResult.value.locationId, 12);
      expect(
        fakeHttpHelper.lastCall.uri.path,
        '/api/v1/locations/osm/NODE/999',
      );

      fakeHttpHelper.nextResponse = _jsonResponse(<String, dynamic>{
        'items': <dynamic>[],
        'total': 0,
        'page': 1,
        'size': 10,
        'pages': 0,
      });
      final MaybeError<GetLocationsResult> locationsResult =
          await OpenPricesAPIClient.getLocations(
            GetLocationsParameters(),
            bearerToken: 'tok-loc',
          );
      expect(locationsResult.isError, isFalse);
      expect(fakeHttpHelper.lastCall.uri.path, '/api/v1/locations');
      expect(fakeHttpHelper.lastCall.bearerToken, 'tok-loc');

      fakeHttpHelper.nextResponse = _jsonResponse(<String, dynamic>{
        'id': 15,
        'type': 'OSM',
        'osm_name': 'Market',
        'created': '2025-01-15T10:00:00Z',
      });
      final MaybeError<Location> locationResult =
          await OpenPricesAPIClient.getLocation(15);
      expect(locationResult.isError, isFalse);
      expect(locationResult.value.locationId, 15);
      expect(fakeHttpHelper.lastCall.uri.path, '/api/v1/locations/15');

      fakeHttpHelper.nextResponse = _jsonResponse(<String, dynamic>{
        'items': <dynamic>[],
        'total': 0,
        'page': 1,
        'size': 10,
        'pages': 0,
      });
      final MaybeError<GetChallengesResult> challengesResult =
          await OpenPricesAPIClient.getChallenges(GetChallengesParameters());
      expect(challengesResult.isError, isFalse);
      expect(fakeHttpHelper.lastCall.uri.path, '/api/v1/challenges');

      fakeHttpHelper.nextResponse = _jsonResponse(<String, dynamic>{
        'id': 3,
        'title': 'Summer Challenge',
        'start_date': '2025-06-01T00:00:00Z',
        'end_date': '2025-08-31T00:00:00Z',
        'created': '2025-05-01T00:00:00Z',
      });
      final MaybeError<Challenge> challengeResult =
          await OpenPricesAPIClient.getChallenge(3);
      expect(challengeResult.isError, isFalse);
      expect(challengeResult.value.id, 3);
      expect(challengeResult.value.title, 'Summer Challenge');
      expect(fakeHttpHelper.lastCall.uri.path, '/api/v1/challenges/3');

      fakeHttpHelper.nextResponse = _jsonResponse(<String, dynamic>{
        'items': <dynamic>[],
        'total': 0,
        'page': 1,
        'size': 10,
        'pages': 0,
      });
      final MaybeError<GetPriceProductsResult> priceProductsResult =
          await OpenPricesAPIClient.getPriceProducts(
            GetPriceProductsParameters(),
            bearerToken: 'tok-prod',
          );
      expect(priceProductsResult.isError, isFalse);
      expect(fakeHttpHelper.lastCall.uri.path, '/api/v1/products');
      expect(fakeHttpHelper.lastCall.bearerToken, 'tok-prod');

      fakeHttpHelper.nextResponse = _jsonResponse(<String, dynamic>{
        'id': 88,
        'code': '3017620422003',
        'categories_tags': <String>[],
        'brands_tags': <String>[],
        'labels_tags': <String>[],
        'unique_scans_n': 1,
        'created': '2025-01-15T10:00:00Z',
      });
      final MaybeError<PriceProduct> productByIdResult =
          await OpenPricesAPIClient.getPriceProductById(88);
      expect(productByIdResult.isError, isFalse);
      expect(productByIdResult.value.productId, 88);
      expect(fakeHttpHelper.lastCall.uri.path, '/api/v1/products/88');

      final MaybeError<PriceProduct> productByCodeResult =
          await OpenPricesAPIClient.getPriceProductByCode('3017620422003');
      expect(productByCodeResult.isError, isFalse);
      expect(productByCodeResult.value.code, '3017620422003');
      expect(
        fakeHttpHelper.lastCall.uri.path,
        '/api/v1/products/code/3017620422003',
      );

      fakeHttpHelper.nextResponse = _jsonResponse(<String, dynamic>{
        'status': OpenPricesAPIClient.statusRunning,
      });
      final MaybeError<String> statusResult =
          await OpenPricesAPIClient.getStatus();
      expect(statusResult.isError, isFalse);
      expect(statusResult.value, OpenPricesAPIClient.statusRunning);
      expect(fakeHttpHelper.lastCall.uri.path, '/api/v1/status');

      fakeHttpHelper.nextResponse = _jsonResponse(<String, dynamic>{
        'user_id': 'alice',
        'created': '2025-01-15T10:00:00Z',
      });
      final MaybeError<Session> sessionResult =
          await OpenPricesAPIClient.getUserSession(bearerToken: 'tok-session');
      expect(sessionResult.isError, isFalse);
      expect(sessionResult.value.userId, 'alice');
      expect(fakeHttpHelper.lastCall.uri.path, '/api/v1/session');
      expect(fakeHttpHelper.lastCall.bearerToken, 'tok-session');

      fakeHttpHelper.nextResponse = _jsonResponse(<String, dynamic>{
        'items': <dynamic>[],
        'total': 0,
        'page': 1,
        'size': 10,
        'pages': 0,
      });
      final MaybeError<GetProofsResult> proofsResult =
          await OpenPricesAPIClient.getProofs(
            GetProofsParameters(),
            bearerToken: 'tok-proofs',
          );
      expect(proofsResult.isError, isFalse);
      expect(fakeHttpHelper.lastCall.uri.path, '/api/v1/proofs');
      expect(fakeHttpHelper.lastCall.bearerToken, 'tok-proofs');

      fakeHttpHelper.nextResponse = _jsonResponse(<String, dynamic>{
        'id': 55,
        'owner': 'alice',
        'price_count': 2,
        'created': '2025-01-15T10:00:00Z',
      });
      final MaybeError<Proof> proofResult = await OpenPricesAPIClient.getProof(
        55,
        bearerToken: 'tok-proof',
      );
      expect(proofResult.isError, isFalse);
      expect(proofResult.value.id, 55);
      expect(fakeHttpHelper.lastCall.uri.path, '/api/v1/proofs/55');
      expect(fakeHttpHelper.lastCall.bearerToken, 'tok-proof');

      fakeHttpHelper.nextResponse = _jsonResponse(<String, dynamic>{
        'items': <dynamic>[],
        'total': 0,
        'page': 1,
        'size': 10,
        'pages': 0,
      });
      final MaybeError<GetUsersResult> usersResult =
          await OpenPricesAPIClient.getUsers(
            GetUsersParameters(),
            bearerToken: 'tok-users',
          );
      expect(usersResult.isError, isFalse);
      expect(fakeHttpHelper.lastCall.uri.path, '/api/v1/users');
      expect(fakeHttpHelper.lastCall.bearerToken, 'tok-users');

      fakeHttpHelper.nextResponse = _jsonResponse(<String, dynamic>{
        'price_count': 100,
      });
      final MaybeError<PriceTotalStats> statsResult =
          await OpenPricesAPIClient.getStats();
      expect(statsResult.isError, isFalse);
      expect(statsResult.value.priceCount, 100);
      expect(fakeHttpHelper.lastCall.uri.path, '/api/v1/stats');

      fakeHttpHelper.nextResponse = _jsonResponse(<String, dynamic>{
        'items': <dynamic>[],
        'total': 0,
        'page': 1,
        'size': 10,
        'pages': 0,
      });
      final MaybeError<GetPriceTagsResult> priceTagsResult =
          await OpenPricesAPIClient.getPriceTags(
            GetPriceTagsParameters(),
            bearerToken: 'tok-tags',
          );
      expect(priceTagsResult.isError, isFalse);
      expect(fakeHttpHelper.lastCall.uri.path, '/api/v1/price-tags');
      expect(fakeHttpHelper.lastCall.bearerToken, 'tok-tags');

      fakeHttpHelper.nextResponse = _jsonResponse(<String, dynamic>{
        'id': 91,
        'proof_id': 55,
      });
      final MaybeError<PriceTag> priceTagResult =
          await OpenPricesAPIClient.getPriceTag(91, bearerToken: 'tok-tag');
      expect(priceTagResult.isError, isFalse);
      expect(priceTagResult.value.id, 91);
      expect(fakeHttpHelper.lastCall.uri.path, '/api/v1/price-tags/91');
      expect(fakeHttpHelper.lastCall.bearerToken, 'tok-tag');

      fakeHttpHelper.nextResponse = _jsonResponse(<String, dynamic>{
        'items': <dynamic>[],
        'total': 0,
        'page': 1,
        'size': 10,
        'pages': 0,
      });
      final MaybeError<GetReceiptItemsResult> receiptItemsResult =
          await OpenPricesAPIClient.getReceiptItems(
            GetReceiptItemsParameters(),
            bearerToken: 'tok-items',
          );
      expect(receiptItemsResult.isError, isFalse);
      expect(fakeHttpHelper.lastCall.uri.path, '/api/v1/receipt-items');
      expect(fakeHttpHelper.lastCall.bearerToken, 'tok-items');

      fakeHttpHelper.nextResponse = _jsonResponse(<String, dynamic>{
        'id': 101,
        'proof_id': 55,
      });
      final MaybeError<ReceiptItem> receiptItemResult =
          await OpenPricesAPIClient.getReceiptItem(
            101,
            bearerToken: 'tok-item',
          );
      expect(receiptItemResult.isError, isFalse);
      expect(receiptItemResult.value.id, 101);
      expect(fakeHttpHelper.lastCall.uri.path, '/api/v1/receipt-items/101');
      expect(fakeHttpHelper.lastCall.bearerToken, 'tok-item');
    });

    test(
      'HTTP 200 invalid JSON returns responseError for standard GET',
      () async {
        fakeHttpHelper.nextResponse = http.Response('not-valid-json', 200);

        final MaybeError<PriceUser> userResult =
            await OpenPricesAPIClient.getUser('alice');
        expect(userResult.isError, isTrue);
        expect(userResult.isValueNull, isTrue);
        expect(userResult.statusCode, 200);
        expect(userResult.error, 'not-valid-json');

        final MaybeError<GetPricesResult> pricesResult =
            await OpenPricesAPIClient.getPrices(GetPricesParameters());
        expect(pricesResult.isError, isTrue);
        expect(pricesResult.isValueNull, isTrue);
        expect(pricesResult.statusCode, 200);
        expect(pricesResult.error, 'not-valid-json');

        final MaybeError<String> statusResult =
            await OpenPricesAPIClient.getStatus();
        expect(statusResult.isError, isTrue);
        expect(statusResult.isValueNull, isTrue);
        expect(statusResult.statusCode, 200);
        expect(statusResult.error, 'not-valid-json');

        // Also verify missing expected field inside valid JSON triggers responseError.
        fakeHttpHelper.nextResponse = _jsonResponse(<String, dynamic>{});
        final MaybeError<String> missingFieldStatus =
            await OpenPricesAPIClient.getStatus();
        expect(missingFieldStatus.isError, isTrue);
        expect(missingFieldStatus.isValueNull, isTrue);
        expect(missingFieldStatus.statusCode, 200);
      },
    );

    test('HTTP 200 invalid JSON returns unreadableResponse for getChallenges and getChallenge', () async {
      fakeHttpHelper.nextResponse = http.Response('not-valid-json', 200);

      final MaybeError<GetChallengesResult> challengesResult =
          await OpenPricesAPIClient.getChallenges(GetChallengesParameters());
      expect(challengesResult.isError, isFalse);
      expect(challengesResult.isValueNull, isTrue);
      expect(challengesResult.statusCode, 200);
      expect(challengesResult.error, 'not-valid-json');

      final MaybeError<Challenge> challengeResult =
          await OpenPricesAPIClient.getChallenge(3);
      expect(challengeResult.isError, isFalse);
      expect(challengeResult.isValueNull, isTrue);
      expect(challengeResult.statusCode, 200);
      expect(challengeResult.error, 'not-valid-json');
    });

    test('Non-200 GET responses return responseError', () async {
      fakeHttpHelper.nextResponse = _jsonResponse(<String, dynamic>{
        'detail': 'Not found.',
      }, 404);

      final MaybeError<Price> priceResult = await OpenPricesAPIClient.getPrice(
        999,
      );
      expect(priceResult.isError, isTrue);
      expect(priceResult.isValueNull, isTrue);
      expect(priceResult.statusCode, 404);
      expect(priceResult.detailError, 'Not found.');

      // Challenges endpoints must still return responseError (isError == true) on non-200.
      final MaybeError<GetChallengesResult> challengesResult =
          await OpenPricesAPIClient.getChallenges(GetChallengesParameters());
      expect(challengesResult.isError, isTrue);
      expect(challengesResult.isValueNull, isTrue);
      expect(challengesResult.statusCode, 404);
      expect(challengesResult.detailError, 'Not found.');

      final MaybeError<Challenge> challengeResult =
          await OpenPricesAPIClient.getChallenge(999);
      expect(challengeResult.isError, isTrue);
      expect(challengeResult.isValueNull, isTrue);
      expect(challengeResult.statusCode, 404);
      expect(challengeResult.detailError, 'Not found.');
    });
  });

  group('$OpenPricesAPIClient DELETE', () {
    test(
      'HTTP 204 returns true for deleteUserSession, deletePrice, deleteProof',
      () async {
        fakeHttpHelper.nextResponse = http.Response('', 204);

        final MaybeError<bool> sessionResult =
            await OpenPricesAPIClient.deleteUserSession(
              uriHelper: uriHelperFoodTest,
              bearerToken: 'tok-del-session',
            );
        expect(sessionResult.isError, isFalse);
        expect(sessionResult.value, isTrue);
        expect(fakeHttpHelper.lastCall.method, 'DELETE');
        expect(fakeHttpHelper.lastCall.uri.path, '/api/v1/session');
        expect(fakeHttpHelper.lastCall.uriHelper, uriHelperFoodTest);
        expect(fakeHttpHelper.lastCall.bearerToken, 'tok-del-session');

        final MaybeError<bool> priceResult =
            await OpenPricesAPIClient.deletePrice(
              priceId: 42,
              bearerToken: 'tok-del-price',
            );
        expect(priceResult.isError, isFalse);
        expect(priceResult.value, isTrue);
        expect(fakeHttpHelper.lastCall.method, 'DELETE');
        expect(fakeHttpHelper.lastCall.uri.path, '/api/v1/prices/42');
        expect(fakeHttpHelper.lastCall.bearerToken, 'tok-del-price');

        final MaybeError<bool> proofResult =
            await OpenPricesAPIClient.deleteProof(
              proofId: 55,
              bearerToken: 'tok-del-proof',
            );
        expect(proofResult.isError, isFalse);
        expect(proofResult.value, isTrue);
        expect(fakeHttpHelper.lastCall.method, 'DELETE');
        expect(fakeHttpHelper.lastCall.uri.path, '/api/v1/proofs/55');
        expect(fakeHttpHelper.lastCall.bearerToken, 'tok-del-proof');
      },
    );

    test('Non-204 DELETE responses return responseError', () async {
      fakeHttpHelper.nextResponse = _jsonResponse(<String, dynamic>{
        'detail': 'No Proof matches the given query.',
      }, 404);

      final MaybeError<bool> proofResult =
          await OpenPricesAPIClient.deleteProof(
            proofId: 55,
            bearerToken: 'tok-del',
          );
      expect(proofResult.isError, isTrue);
      expect(proofResult.statusCode, 404);
      expect(proofResult.detailError, 'No Proof matches the given query.');

      // HTTP 200 is not 204, so DELETE must treat it as responseError.
      fakeHttpHelper.nextResponse = http.Response('ok', 200);
      final MaybeError<bool> sessionResult =
          await OpenPricesAPIClient.deleteUserSession(bearerToken: 'tok-del');
      expect(sessionResult.isError, isTrue);
      expect(sessionResult.statusCode, 200);

      final MaybeError<bool> priceResult =
          await OpenPricesAPIClient.deletePrice(
            priceId: 42,
            bearerToken: 'tok-del',
          );
      expect(priceResult.isError, isTrue);
      expect(priceResult.statusCode, 200);
    });
  });

  group('$OpenPricesAPIClient PATCH', () {
    test(
      'HTTP 200 returns true with user=null and addUserAgentParameters=false',
      () async {
        fakeHttpHelper.nextResponse = _jsonResponse(<String, dynamic>{});

        final UpdatePriceParameters priceParams = UpdatePriceParameters()
          ..price = 3.99
          ..currency = Currency.EUR;
        final MaybeError<bool> priceResult =
            await OpenPricesAPIClient.updatePrice(
              42,
              parameters: priceParams,
              uriHelper: uriHelperFoodTest,
              bearerToken: 'tok-patch-price',
            );
        expect(priceResult.isError, isFalse);
        expect(priceResult.value, isTrue);
        expect(fakeHttpHelper.lastCall.method, 'PATCH');
        expect(fakeHttpHelper.lastCall.uri.path, '/api/v1/prices/42');
        expect(fakeHttpHelper.lastCall.uriHelper, uriHelperFoodTest);
        expect(fakeHttpHelper.lastCall.bearerToken, 'tok-patch-price');
        expect(fakeHttpHelper.lastCall.user, isNull);
        expect(fakeHttpHelper.lastCall.addUserAgentParameters, isFalse);
        expect(fakeHttpHelper.lastCall.body, priceParams.toJson());

        final UpdateProofParameters proofParams = UpdateProofParameters()
          ..type = ProofType.receipt
          ..currency = Currency.USD;
        final MaybeError<bool> proofResult =
            await OpenPricesAPIClient.updateProof(
              55,
              parameters: proofParams,
              bearerToken: 'tok-patch-proof',
            );
        expect(proofResult.isError, isFalse);
        expect(proofResult.value, isTrue);
        expect(fakeHttpHelper.lastCall.method, 'PATCH');
        expect(fakeHttpHelper.lastCall.uri.path, '/api/v1/proofs/55');
        expect(fakeHttpHelper.lastCall.bearerToken, 'tok-patch-proof');
        expect(fakeHttpHelper.lastCall.user, isNull);
        expect(fakeHttpHelper.lastCall.addUserAgentParameters, isFalse);
        expect(fakeHttpHelper.lastCall.body, proofParams.toJson());
      },
    );

    test('Non-200 PATCH responses return responseError', () async {
      fakeHttpHelper.nextResponse = _jsonResponse(<String, dynamic>{
        'detail': 'Permission denied.',
      }, 403);

      final MaybeError<bool> priceResult =
          await OpenPricesAPIClient.updatePrice(
            42,
            parameters: UpdatePriceParameters()..price = 1.5,
            bearerToken: 'tok-patch',
          );
      expect(priceResult.isError, isTrue);
      expect(priceResult.statusCode, 403);
      expect(priceResult.detailError, 'Permission denied.');
      expect(fakeHttpHelper.lastCall.addUserAgentParameters, isFalse);

      final MaybeError<bool> proofResult =
          await OpenPricesAPIClient.updateProof(
            55,
            parameters: UpdateProofParameters()..type = ProofType.priceTag,
            bearerToken: 'tok-patch',
          );
      expect(proofResult.isError, isTrue);
      expect(proofResult.statusCode, 403);
      expect(proofResult.detailError, 'Permission denied.');
      expect(fakeHttpHelper.lastCall.addUserAgentParameters, isFalse);
    });
  });
}
