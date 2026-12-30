import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:test/test.dart';

import 'mock_http_helper.dart';
import 'test_constants.dart';

const String _priceTagFixture = '''
{
  "id": 1,
  "price_id": 31516,
  "predictions": [],
  "proof": null,
  "image_path": "0001/123456.jpg",
  "bounding_box": [0.0, 0.0, 0.7369, 0.9874],
  "status": 1,
  "prediction_count": 0,
  "created_by": "test_user",
  "updated_by": null,
  "tags": [],
  "created": "2024-12-18T11:07:51.964179Z",
  "updated": "2024-12-18T11:07:51.964179Z",
  "proof_prediction": null
}
''';

void main() {
  OpenFoodAPIConfiguration.userAgent = TestConstants.TEST_USER_AGENT;

  group('Parameter classes toJson and validation', () {
    test('CreatePriceTagParameters with all fields', () {
      final CreatePriceTagParameters params = CreatePriceTagParameters(
        proofId: 10,
        boundingBox: [0.1, 0.2, 0.3, 0.4],
        status: 1,
        priceId: 99,
      );

      final Map<String, dynamic> json = params.toJson();
      expect(json['proof_id'], equals(10));
      expect(json['bounding_box'], equals([0.1, 0.2, 0.3, 0.4]));
      expect(json['status'], equals(1));
      expect(json['price_id'], equals(99));
    });

    test('CreatePriceTagParameters with only required fields', () {
      final CreatePriceTagParameters params = CreatePriceTagParameters(
        proofId: 5,
        boundingBox: [0.0, 0.0, 1.0, 1.0],
      );

      final Map<String, dynamic> json = params.toJson();
      expect(json['proof_id'], equals(5));
      expect(json['bounding_box'], equals([0.0, 0.0, 1.0, 1.0]));
      expect(json.containsKey('status'), isFalse);
      expect(json.containsKey('price_id'), isFalse);
    });

    test('CreatePriceTagParameters validation', () {
      expect(
        () => CreatePriceTagParameters(
          proofId: 0,
          boundingBox: [0.1, 0.2, 0.3, 0.4],
        ),
        throwsArgumentError,
      );
      expect(
        () => CreatePriceTagParameters(
          proofId: -1,
          boundingBox: [0.1, 0.2, 0.3, 0.4],
        ),
        throwsArgumentError,
      );
      expect(
        () =>
            CreatePriceTagParameters(proofId: 1, boundingBox: [0.1, 0.2, 0.3]),
        throwsArgumentError,
      );
      expect(
        () => CreatePriceTagParameters(
          proofId: 1,
          boundingBox: [0.1, 0.2, 0.3, 0.4, 0.5],
        ),
        throwsArgumentError,
      );
      expect(
        () => CreatePriceTagParameters(
          proofId: 1,
          boundingBox: [-0.1, 0.2, 0.3, 0.4],
        ),
        throwsArgumentError,
      );
      expect(
        () => CreatePriceTagParameters(
          proofId: 1,
          boundingBox: [0.1, 0.2, 1.1, 0.4],
        ),
        throwsArgumentError,
      );
      expect(
        () => CreatePriceTagParameters(
          proofId: 1,
          boundingBox: [0.5, 0.2, 0.5, 0.4],
        ),
        throwsArgumentError,
      );
      expect(
        () => CreatePriceTagParameters(
          proofId: 1,
          boundingBox: [0.1, 0.6, 0.3, 0.4],
        ),
        throwsArgumentError,
      );
      expect(
        () => CreatePriceTagParameters(
          proofId: 1,
          boundingBox: [0.1, 0.2, 0.3, 0.4],
          priceId: 0,
        ),
        throwsArgumentError,
      );
      expect(
        () => CreatePriceTagParameters(
          proofId: 1,
          boundingBox: [0.1, 0.2, 0.3, 0.4],
          priceId: -1,
        ),
        throwsArgumentError,
      );
      expect(
        () => CreatePriceTagParameters(
          proofId: 1,
          boundingBox: [0.1, 0.2, 0.3, 0.4],
          priceId: null,
        ),
        returnsNormally,
      );
      expect(
        () => CreatePriceTagParameters(
          proofId: 1,
          boundingBox: [0.1, 0.2, 0.3, 0.4],
          priceId: 1,
        ),
        returnsNormally,
      );
      final CreatePriceTagParameters mutatedCreate = CreatePriceTagParameters(
        proofId: 1,
        boundingBox: [0.1, 0.2, 0.3, 0.4],
        priceId: 1,
      )..priceId = 0;
      expect(mutatedCreate.toJson, throwsArgumentError);
    });

    test('UpdatePriceTagParameters with every field', () {
      final UpdatePriceTagParameters params = UpdatePriceTagParameters(
        boundingBox: [0.1, 0.2, 0.3, 0.4],
        status: 10,
        priceId: 42,
      );

      final Map<String, dynamic> json = params.toJson();
      expect(json['bounding_box'], equals([0.1, 0.2, 0.3, 0.4]));
      expect(json['status'], equals(10));
      expect(json['price_id'], equals(42));
    });

    test('UpdatePriceTagParameters with only one field', () {
      final UpdatePriceTagParameters boxOnly = UpdatePriceTagParameters(
        boundingBox: [0.2, 0.3, 0.8, 0.9],
      );
      expect(
        boxOnly.toJson(),
        equals({
          'bounding_box': [0.2, 0.3, 0.8, 0.9],
        }),
      );

      final UpdatePriceTagParameters statusOnly = UpdatePriceTagParameters(
        status: 0,
      );
      expect(statusOnly.toJson(), equals({'status': 0}));

      final UpdatePriceTagParameters priceIdOnly = UpdatePriceTagParameters(
        priceId: 1234,
      );
      expect(priceIdOnly.toJson(), equals({'price_id': 1234}));
    });

    test('UpdatePriceTagParameters with no fields omits all keys', () {
      final UpdatePriceTagParameters emptyParams = UpdatePriceTagParameters();
      expect(emptyParams.toJson(), isEmpty);
    });

    test('UpdatePriceTagParameters validation', () {
      expect(
        () => UpdatePriceTagParameters(boundingBox: [0.1, 0.2]),
        throwsArgumentError,
      );
      expect(
        () => UpdatePriceTagParameters(boundingBox: [0.1, 0.2, 0.3, 0.4, 0.5]),
        throwsArgumentError,
      );
      expect(
        () => UpdatePriceTagParameters(boundingBox: [0.0, -0.1, 0.5, 0.5]),
        throwsArgumentError,
      );
      expect(
        () => UpdatePriceTagParameters(boundingBox: [0.0, 0.0, 0.5, 1.2]),
        throwsArgumentError,
      );
      expect(
        () => UpdatePriceTagParameters(boundingBox: [0.6, 0.1, 0.4, 0.9]),
        throwsArgumentError,
      );
      expect(
        () => UpdatePriceTagParameters(boundingBox: [0.1, 0.5, 0.9, 0.5]),
        throwsArgumentError,
      );
      expect(() => UpdatePriceTagParameters(priceId: 0), throwsArgumentError);
      expect(() => UpdatePriceTagParameters(priceId: -1), throwsArgumentError);
      expect(() => UpdatePriceTagParameters(priceId: null), returnsNormally);
      expect(() => UpdatePriceTagParameters(priceId: 1), returnsNormally);
      final UpdatePriceTagParameters mutatedUpdate = UpdatePriceTagParameters(
        priceId: 1,
      )..priceId = -1;
      expect(mutatedUpdate.toJson, throwsArgumentError);
    });
  });

  group('Mocked price tag writes', () {
    late HttpHelper originalHttpHelper;
    late MockHttpHelper mockHttpHelper;

    setUp(() {
      originalHttpHelper = HttpHelper.instance;
      mockHttpHelper = MockHttpHelper();
      HttpHelper.instance = mockHttpHelper;
    });

    tearDown(() {
      HttpHelper.instance = originalHttpHelper;
    });

    group('createPriceTag', () {
      test('success 201 returns PriceTag', () async {
        mockHttpHelper.responseToReturn = http.Response.bytes(
          utf8.encode(_priceTagFixture),
          201,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );

        final CreatePriceTagParameters params = CreatePriceTagParameters(
          proofId: 13117,
          boundingBox: [0.0, 0.0, 0.7369, 0.9874],
          status: 1,
          priceId: 31516,
        );

        final MaybeError<PriceTag?> result =
            await OpenPricesAPIClient.createPriceTag(
              parameters: params,
              bearerToken: 'my-token',
            );

        expect(result.isError, isFalse);
        expect(result.value, isNotNull);
        expect(result.value!.id, equals(1));
        expect(mockHttpHelper.lastMethod, equals('POST'));
        expect(mockHttpHelper.lastUri?.path, equals('/api/v1/price-tags'));
        expect(mockHttpHelper.lastBearerToken, equals('my-token'));
        expect(
          jsonDecode(mockHttpHelper.lastJsonBody!),
          equals(<String, dynamic>{
            'proof_id': 13117,
            'bounding_box': [0.0, 0.0, 0.7369, 0.9874],
            'status': 1,
            'price_id': 31516,
          }),
        );
        expect(mockHttpHelper.lastJsonBody, contains('0.0'));
      });

      test('error response 400', () async {
        mockHttpHelper.responseToReturn = http.Response(
          '{"detail":"Proof does not exist"}',
          400,
        );

        final MaybeError<PriceTag?> result =
            await OpenPricesAPIClient.createPriceTag(
              parameters: CreatePriceTagParameters(
                proofId: 99999,
                boundingBox: [0.0, 0.0, 1.0, 1.0],
              ),
              bearerToken: 'my-token',
            );

        expect(result.isError, isTrue);
        expect(result.statusCode, equals(400));
        expect(result.detailError, equals('Proof does not exist'));
      });

      test('decode failure returns unreadableResponse', () async {
        mockHttpHelper.responseToReturn = http.Response('not valid json', 201);

        final MaybeError<PriceTag?> result =
            await OpenPricesAPIClient.createPriceTag(
              parameters: CreatePriceTagParameters(
                proofId: 1,
                boundingBox: [0.0, 0.0, 1.0, 1.0],
              ),
              bearerToken: 'my-token',
            );

        expect(result.isError, isFalse);
        expect(result.isValueNull, isTrue);
        expect(result.value, isNull);
      });

      test('malformed UTF-8 bytes 201 returns unreadableResponse', () async {
        mockHttpHelper.responseToReturn = http.Response.bytes(<int>[255], 201);

        final MaybeError<PriceTag?> result =
            await OpenPricesAPIClient.createPriceTag(
              parameters: CreatePriceTagParameters(
                proofId: 1,
                boundingBox: [0.0, 0.0, 1.0, 1.0],
              ),
              bearerToken: 'my-token',
            );

        expect(result.isError, isFalse);
        expect(result.isValueNull, isTrue);
        expect(result.value, isNull);
        expect(result.error, isNotNull);
      });
    });

    group('updatePriceTag', () {
      test('success 200 returns true', () async {
        mockHttpHelper.responseToReturn = http.Response.bytes(
          utf8.encode(_priceTagFixture),
          200,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );

        final UpdatePriceTagParameters params = UpdatePriceTagParameters(
          boundingBox: [0.1, 0.2, 0.8, 0.9],
          status: 2,
        );

        final MaybeError<bool> result =
            await OpenPricesAPIClient.updatePriceTag(
              1,
              parameters: params,
              bearerToken: 'update-token',
            );

        expect(result.isError, isFalse);
        expect(result.value, isTrue);
        expect(mockHttpHelper.lastMethod, equals('PATCH'));
        expect(mockHttpHelper.lastUri?.path, equals('/api/v1/price-tags/1'));
        expect(mockHttpHelper.lastBearerToken, equals('update-token'));
        expect(mockHttpHelper.lastAddUserAgentParameters, isFalse);
        expect(
          mockHttpHelper.lastBodyMap,
          equals(<String, dynamic>{
            'bounding_box': [0.1, 0.2, 0.8, 0.9],
            'status': 2,
          }),
        );
        expect(mockHttpHelper.lastBodyMap!.containsKey('price_id'), isFalse);
      });

      test('error response 404', () async {
        mockHttpHelper.responseToReturn = http.Response(
          '{"detail":"Not found"}',
          404,
        );

        final MaybeError<bool> result =
            await OpenPricesAPIClient.updatePriceTag(
              99999,
              parameters: UpdatePriceTagParameters(status: 0),
              bearerToken: 'token',
            );

        expect(result.isError, isTrue);
        expect(result.statusCode, equals(404));
        expect(result.detailError, equals('Not found'));
      });
    });

    group('deletePriceTag', () {
      test('success 204 returns true', () async {
        mockHttpHelper.responseToReturn = http.Response('', 204);

        final MaybeError<bool> result =
            await OpenPricesAPIClient.deletePriceTag(
              priceTagId: 1,
              bearerToken: 'delete-token',
            );

        expect(result.isError, isFalse);
        expect(result.value, isTrue);
        expect(mockHttpHelper.lastMethod, equals('DELETE'));
        expect(mockHttpHelper.lastUri?.path, equals('/api/v1/price-tags/1'));
        expect(mockHttpHelper.lastBearerToken, equals('delete-token'));
      });

      test('403 for linked price tag remains readable', () async {
        mockHttpHelper.responseToReturn = http.Response(
          '{"detail":"Cannot delete price tag with associated prices."}',
          403,
        );

        final MaybeError<bool> result =
            await OpenPricesAPIClient.deletePriceTag(
              priceTagId: 2,
              bearerToken: 'delete-token',
            );

        expect(result.isError, isTrue);
        expect(result.statusCode, equals(403));
        expect(
          result.detailError,
          equals('Cannot delete price tag with associated prices.'),
        );
        expect(
          result.error,
          contains('Cannot delete price tag with associated prices.'),
        );
      });

      test('403 with malformed UTF-8 bytes remains readable', () async {
        mockHttpHelper.responseToReturn = http.Response.bytes(<int>[255], 403);

        final MaybeError<bool> result =
            await OpenPricesAPIClient.deletePriceTag(
              priceTagId: 2,
              bearerToken: 'delete-token',
            );

        expect(result.isError, isTrue);
        expect(result.statusCode, equals(403));
        expect(result.error, isNotNull);
        expect(result.detailError, isNotNull);
      });

      test('error response 404', () async {
        mockHttpHelper.responseToReturn = http.Response(
          '{"detail":"Not found"}',
          404,
        );

        final MaybeError<bool> result =
            await OpenPricesAPIClient.deletePriceTag(
              priceTagId: 99999,
              bearerToken: 'token',
            );

        expect(result.isError, isTrue);
        expect(result.statusCode, equals(404));
        expect(result.detailError, equals('Not found'));
      });
    });
  });

  group('Live OpenPricesAPIClient price tag writes', () {
    const UriProductHelper uriHelper = uriHelperFoodTest;
    const User user = TestConstants.TEST_USER;

    late String bearerToken;

    setUpAll(() async {
      final MaybeError<String> token =
          await OpenPricesAPIClient.getAuthenticationToken(
            username: user.userId,
            password: user.password,
            uriHelper: uriHelper,
          );
      expect(token.isError, isFalse);
      bearerToken = token.value;
    });

    tearDownAll(() async {
      await OpenPricesAPIClient.deleteUserSession(
        uriHelper: uriHelper,
        bearerToken: bearerToken,
      );
    });

    test('create, update, and delete price tag cycle', () async {
      final MaybeError<GetProofsResult> proofsResult =
          await OpenPricesAPIClient.getProofs(
            GetProofsParameters()
              ..pageSize = 1
              ..type = ProofType.priceTag
              ..owner = TestConstants.TEST_USER.userId,
            uriHelper: uriHelper,
            bearerToken: bearerToken,
          );
      expect(proofsResult.isError, isFalse, reason: proofsResult.error);
      if (proofsResult.value.items == null ||
          proofsResult.value.items!.isEmpty) {
        markTestSkipped(
          'No PRICE_TAG proof owned by ${TestConstants.TEST_USER.userId} available on TEST server',
        );
        return;
      }

      final int proofId = proofsResult.value.items!.first.id;
      final MaybeError<PriceTag?> createResult =
          await OpenPricesAPIClient.createPriceTag(
            parameters: CreatePriceTagParameters(
              proofId: proofId,
              boundingBox: [0.1, 0.1, 0.2, 0.2],
            ),
            uriHelper: uriHelper,
            bearerToken: bearerToken,
          );
      expect(createResult.isError, isFalse, reason: createResult.error);
      expect(createResult.value, isNotNull);
      expect(
        createResult.value!.id,
        isNotNull,
        reason: 'Created price tag must include an id for update/delete',
      );
      final int createdId = createResult.value!.id!;

      late final MaybeError<bool> deleteResult;
      try {
        final MaybeError<bool> updateResult =
            await OpenPricesAPIClient.updatePriceTag(
              createdId,
              parameters: UpdatePriceTagParameters(status: 2),
              uriHelper: uriHelper,
              bearerToken: bearerToken,
            );
        expect(updateResult.isError, isFalse, reason: updateResult.error);
        expect(updateResult.value, isTrue);
      } finally {
        deleteResult = await OpenPricesAPIClient.deletePriceTag(
          priceTagId: createdId,
          uriHelper: uriHelper,
          bearerToken: bearerToken,
        );
      }
      expect(deleteResult.isError, isFalse, reason: deleteResult.error);
      expect(deleteResult.value, isTrue);
    });

    test('deletePriceTag on unknown ID returns error', () async {
      final MaybeError<bool> result = await OpenPricesAPIClient.deletePriceTag(
        priceTagId: 999999999,
        uriHelper: uriHelper,
        bearerToken: bearerToken,
      );
      expect(result.isError, isTrue);
    });
  });
}
