import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:test/test.dart';

import 'mock_http_helper.dart';
import 'test_constants.dart';

const String _receiptItemFixture = '''
{
  "id": 6520,
  "proof_id": 28961,
  "price_id": 96248,
  "order": 1,
  "predicted_data": {"price": 2.5},
  "status": 1,
  "schema_version": "1.0",
  "created": "2025-04-13T17:50:16.219168Z",
  "updated": "2025-04-13T17:50:16.219472Z",
  "proof_prediction": 42
}
''';

void main() {
  OpenFoodAPIConfiguration.userAgent = TestConstants.TEST_USER_AGENT;

  group('Parameter classes toJson and validation', () {
    test('CreateReceiptItemParameters with all fields', () {
      final CreateReceiptItemParameters params = CreateReceiptItemParameters(
        proofId: 10,
        priceId: 99,
        order: 1,
        predictedData: <String, dynamic>{'price': 2.5, 'product_name': 'Milk'},
        status: 1,
        schemaVersion: '1.0',
        proofPrediction: 7,
      );

      final Map<String, dynamic> json = params.toJson();
      expect(json['proof_id'], equals(10));
      expect(json['price_id'], equals(99));
      expect(json['order'], equals(1));
      expect(
        json['predicted_data'],
        equals(<String, dynamic>{'price': 2.5, 'product_name': 'Milk'}),
      );
      expect(json['status'], equals(1));
      expect(json['schema_version'], equals('1.0'));
      expect(json['proof_prediction'], equals(7));
    });

    test('CreateReceiptItemParameters with only required fields', () {
      final CreateReceiptItemParameters params = CreateReceiptItemParameters(
        proofId: 5,
        priceId: 12,
        order: 0,
      );

      final Map<String, dynamic> json = params.toJson();
      expect(json['proof_id'], equals(5));
      expect(json['price_id'], equals(12));
      expect(json['order'], equals(0));
      expect(json.containsKey('predicted_data'), isFalse);
      expect(json.containsKey('status'), isFalse);
      expect(json.containsKey('schema_version'), isFalse);
      expect(json.containsKey('proof_prediction'), isFalse);
    });

    test('CreateReceiptItemParameters validation', () {
      expect(
        () => CreateReceiptItemParameters(proofId: 0, priceId: 1, order: 1),
        throwsArgumentError,
      );
      expect(
        () => CreateReceiptItemParameters(proofId: -1, priceId: 1, order: 1),
        throwsArgumentError,
      );
      expect(
        () => CreateReceiptItemParameters(proofId: 1, priceId: 0, order: 1),
        throwsArgumentError,
      );
      expect(
        () => CreateReceiptItemParameters(proofId: 1, priceId: -1, order: 1),
        throwsArgumentError,
      );
      expect(
        () => CreateReceiptItemParameters(proofId: 1, priceId: 1, order: -1),
        throwsArgumentError,
      );
      expect(
        () => CreateReceiptItemParameters(
          proofId: 1,
          priceId: 1,
          order: 1,
          status: 0,
        ),
        throwsArgumentError,
      );
      expect(
        () => CreateReceiptItemParameters(
          proofId: 1,
          priceId: 1,
          order: 1,
          status: 2,
        ),
        throwsArgumentError,
      );
      expect(
        () => CreateReceiptItemParameters(
          proofId: 1,
          priceId: 1,
          order: 1,
          status: 1,
        ),
        returnsNormally,
      );
      expect(
        () => CreateReceiptItemParameters(
          proofId: 1,
          priceId: 1,
          order: 1,
          schemaVersion: 'a' * 21,
        ),
        throwsArgumentError,
      );
      expect(
        () => CreateReceiptItemParameters(
          proofId: 1,
          priceId: 1,
          order: 1,
          schemaVersion: 'a' * 20,
        ),
        returnsNormally,
      );
      expect(
        () => CreateReceiptItemParameters(
          proofId: 1,
          priceId: 1,
          order: 1,
          proofPrediction: 0,
        ),
        throwsArgumentError,
      );
      expect(
        () => CreateReceiptItemParameters(
          proofId: 1,
          priceId: 1,
          order: 1,
          proofPrediction: -1,
        ),
        throwsArgumentError,
      );
      expect(
        () => CreateReceiptItemParameters(
          proofId: 1,
          priceId: 1,
          order: 1,
          proofPrediction: null,
        ),
        returnsNormally,
      );
      expect(
        () => CreateReceiptItemParameters(
          proofId: 1,
          priceId: 1,
          order: 1,
          proofPrediction: 1,
        ),
        returnsNormally,
      );
    });

    test('UpdateReceiptItemParameters with every field', () {
      final UpdateReceiptItemParameters params = UpdateReceiptItemParameters(
        proofId: 10,
        priceId: 42,
        order: 2,
        predictedData: <String, dynamic>{'price': 3.5},
        status: 1,
        schemaVersion: '2.0',
        proofPrediction: 9,
      );

      final Map<String, dynamic> json = params.toJson();
      expect(json['proof_id'], equals(10));
      expect(json['price_id'], equals(42));
      expect(json['order'], equals(2));
      expect(json['predicted_data'], equals(<String, dynamic>{'price': 3.5}));
      expect(json['status'], equals(1));
      expect(json['schema_version'], equals('2.0'));
      expect(json['proof_prediction'], equals(9));
    });

    test('UpdateReceiptItemParameters with only one field', () {
      expect(
        UpdateReceiptItemParameters(proofId: 12).toJson(),
        equals(<String, dynamic>{'proof_id': 12}),
      );
      expect(
        UpdateReceiptItemParameters(priceId: 1234).toJson(),
        equals(<String, dynamic>{'price_id': 1234}),
      );
      expect(
        UpdateReceiptItemParameters(order: 0).toJson(),
        equals(<String, dynamic>{'order': 0}),
      );
      expect(
        UpdateReceiptItemParameters(
          predictedData: <String, dynamic>{'price': 1.2},
        ).toJson(),
        equals(<String, dynamic>{
          'predicted_data': <String, dynamic>{'price': 1.2},
        }),
      );
      expect(
        UpdateReceiptItemParameters(status: 0).toJson(),
        equals(<String, dynamic>{'status': 0}),
      );
      expect(
        UpdateReceiptItemParameters(schemaVersion: '1.1').toJson(),
        equals(<String, dynamic>{'schema_version': '1.1'}),
      );
      expect(
        UpdateReceiptItemParameters(proofPrediction: 5).toJson(),
        equals(<String, dynamic>{'proof_prediction': 5}),
      );
    });

    test('UpdateReceiptItemParameters with no fields omits all keys', () {
      final UpdateReceiptItemParameters emptyParams =
          UpdateReceiptItemParameters();
      expect(emptyParams.toJson(), isEmpty);
    });

    test('UpdateReceiptItemParameters validation', () {
      expect(
        () => UpdateReceiptItemParameters(proofId: 0),
        throwsArgumentError,
      );
      expect(
        () => UpdateReceiptItemParameters(proofId: -1),
        throwsArgumentError,
      );
      expect(
        () => UpdateReceiptItemParameters(priceId: 0),
        throwsArgumentError,
      );
      expect(
        () => UpdateReceiptItemParameters(priceId: -1),
        throwsArgumentError,
      );
      expect(() => UpdateReceiptItemParameters(order: -1), throwsArgumentError);
      expect(
        () => UpdateReceiptItemParameters(status: -1),
        throwsArgumentError,
      );
      expect(() => UpdateReceiptItemParameters(status: 2), throwsArgumentError);
      expect(() => UpdateReceiptItemParameters(status: 0), returnsNormally);
      expect(() => UpdateReceiptItemParameters(status: 1), returnsNormally);
      expect(
        () => UpdateReceiptItemParameters(schemaVersion: 'a' * 21),
        throwsArgumentError,
      );
      expect(
        () => UpdateReceiptItemParameters(schemaVersion: 'a' * 20),
        returnsNormally,
      );
      expect(
        () => UpdateReceiptItemParameters(proofPrediction: 0),
        throwsArgumentError,
      );
      expect(
        () => UpdateReceiptItemParameters(proofPrediction: -1),
        throwsArgumentError,
      );
      expect(
        () => UpdateReceiptItemParameters(proofPrediction: null),
        returnsNormally,
      );
      expect(
        () => UpdateReceiptItemParameters(proofPrediction: 1),
        returnsNormally,
      );
      expect(
        () => UpdateReceiptItemParameters(priceId: 1, status: 0),
        throwsArgumentError,
      );
      expect(
        () => UpdateReceiptItemParameters(priceId: 1, status: 1),
        returnsNormally,
      );
      expect(
        () => UpdateReceiptItemParameters(priceId: null, status: 0),
        returnsNormally,
      );
      final UpdateReceiptItemParameters mutatedUpdate =
          UpdateReceiptItemParameters(priceId: 1)..status = 0;
      expect(mutatedUpdate.toJson, throwsArgumentError);
    });
  });

  group('Mocked receipt item writes', () {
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

    group('createReceiptItem', () {
      test('success 201 returns ReceiptItem', () async {
        mockHttpHelper.responseToReturn = http.Response.bytes(
          utf8.encode(_receiptItemFixture),
          201,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );

        final CreateReceiptItemParameters params = CreateReceiptItemParameters(
          proofId: 28961,
          priceId: 96248,
          order: 1,
          predictedData: <String, dynamic>{'price': 2.5},
          status: 1,
          schemaVersion: '1.0',
          proofPrediction: 42,
        );

        final MaybeError<ReceiptItem?> result =
            await OpenPricesAPIClient.createReceiptItem(
              parameters: params,
              bearerToken: 'my-token',
            );

        expect(result.isError, isFalse);
        expect(result.value, isNotNull);
        expect(result.value!.id, equals(6520));
        expect(result.value!.proofId, equals(28961));
        expect(result.value!.priceId, equals(96248));
        expect(result.value!.order, equals(1));
        expect(mockHttpHelper.lastMethod, equals('POST'));
        expect(mockHttpHelper.lastUri?.path, equals('/api/v1/receipt-items'));
        expect(mockHttpHelper.lastBearerToken, equals('my-token'));
        expect(
          jsonDecode(mockHttpHelper.lastJsonBody!),
          equals(<String, dynamic>{
            'proof_id': 28961,
            'price_id': 96248,
            'order': 1,
            'predicted_data': <String, dynamic>{'price': 2.5},
            'status': 1,
            'schema_version': '1.0',
            'proof_prediction': 42,
          }),
        );
      });

      test('error response 400', () async {
        mockHttpHelper.responseToReturn = http.Response(
          '{"detail":"Proof does not exist"}',
          400,
        );

        final MaybeError<ReceiptItem?> result =
            await OpenPricesAPIClient.createReceiptItem(
              parameters: CreateReceiptItemParameters(
                proofId: 99999,
                priceId: 1,
                order: 1,
              ),
              bearerToken: 'my-token',
            );

        expect(result.isError, isTrue);
        expect(result.statusCode, equals(400));
        expect(result.detailError, equals('Proof does not exist'));
      });

      test('decode failure returns unreadableResponse', () async {
        mockHttpHelper.responseToReturn = http.Response('not valid json', 201);

        final MaybeError<ReceiptItem?> result =
            await OpenPricesAPIClient.createReceiptItem(
              parameters: CreateReceiptItemParameters(
                proofId: 1,
                priceId: 1,
                order: 1,
              ),
              bearerToken: 'my-token',
            );

        expect(result.isError, isFalse);
        expect(result.isValueNull, isTrue);
        expect(result.value, isNull);
      });

      test('malformed UTF-8 bytes 201 returns unreadableResponse', () async {
        mockHttpHelper.responseToReturn = http.Response.bytes(<int>[255], 201);

        final MaybeError<ReceiptItem?> result =
            await OpenPricesAPIClient.createReceiptItem(
              parameters: CreateReceiptItemParameters(
                proofId: 1,
                priceId: 1,
                order: 1,
              ),
              bearerToken: 'my-token',
            );

        expect(result.isError, isFalse);
        expect(result.isValueNull, isTrue);
        expect(result.value, isNull);
        expect(result.error, isNotNull);
      });
    });

    group('updateReceiptItem', () {
      test('success 200 returns true', () async {
        mockHttpHelper.responseToReturn = http.Response.bytes(
          utf8.encode(_receiptItemFixture),
          200,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );

        final UpdateReceiptItemParameters params = UpdateReceiptItemParameters(
          order: 2,
          status: 1,
        );

        final MaybeError<bool> result =
            await OpenPricesAPIClient.updateReceiptItem(
              6520,
              parameters: params,
              bearerToken: 'update-token',
            );

        expect(result.isError, isFalse);
        expect(result.value, isTrue);
        expect(mockHttpHelper.lastMethod, equals('PATCH'));
        expect(
          mockHttpHelper.lastUri?.path,
          equals('/api/v1/receipt-items/6520'),
        );
        expect(mockHttpHelper.lastBearerToken, equals('update-token'));
        expect(mockHttpHelper.lastAddUserAgentParameters, isFalse);
        expect(
          mockHttpHelper.lastBodyMap,
          equals(<String, dynamic>{'order': 2, 'status': 1}),
        );
        expect(mockHttpHelper.lastBodyMap!.containsKey('price_id'), isFalse);
      });

      test('error response 404', () async {
        mockHttpHelper.responseToReturn = http.Response(
          '{"detail":"Not found"}',
          404,
        );

        final MaybeError<bool> result =
            await OpenPricesAPIClient.updateReceiptItem(
              99999,
              parameters: UpdateReceiptItemParameters(status: 0),
              bearerToken: 'token',
            );

        expect(result.isError, isTrue);
        expect(result.statusCode, equals(404));
        expect(result.detailError, equals('Not found'));
      });
    });

    group('deleteReceiptItem', () {
      test('success 204 returns true', () async {
        mockHttpHelper.responseToReturn = http.Response('', 204);

        final MaybeError<bool> result =
            await OpenPricesAPIClient.deleteReceiptItem(
              receiptItemId: 6520,
              bearerToken: 'delete-token',
            );

        expect(result.isError, isFalse);
        expect(result.value, isTrue);
        expect(mockHttpHelper.lastMethod, equals('DELETE'));
        expect(
          mockHttpHelper.lastUri?.path,
          equals('/api/v1/receipt-items/6520'),
        );
        expect(mockHttpHelper.lastBearerToken, equals('delete-token'));
      });

      test('403 error remains readable', () async {
        mockHttpHelper.responseToReturn = http.Response(
          '{"detail":"Permission denied."}',
          403,
        );

        final MaybeError<bool> result =
            await OpenPricesAPIClient.deleteReceiptItem(
              receiptItemId: 2,
              bearerToken: 'delete-token',
            );

        expect(result.isError, isTrue);
        expect(result.statusCode, equals(403));
        expect(result.detailError, equals('Permission denied.'));
        expect(result.error, contains('Permission denied.'));
      });

      test('403 with malformed UTF-8 bytes remains readable', () async {
        mockHttpHelper.responseToReturn = http.Response.bytes(<int>[255], 403);

        final MaybeError<bool> result =
            await OpenPricesAPIClient.deleteReceiptItem(
              receiptItemId: 2,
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
            await OpenPricesAPIClient.deleteReceiptItem(
              receiptItemId: 99999,
              bearerToken: 'token',
            );

        expect(result.isError, isTrue);
        expect(result.statusCode, equals(404));
        expect(result.detailError, equals('Not found'));
      });
    });
  });

  group('Live OpenPricesAPIClient receipt item writes', () {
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

    test('createReceiptItem with unknown IDs returns error', () async {
      final MaybeError<ReceiptItem?> result =
          await OpenPricesAPIClient.createReceiptItem(
            parameters: CreateReceiptItemParameters(
              proofId: 999999999,
              priceId: 999999999,
              order: 1,
            ),
            uriHelper: uriHelper,
            bearerToken: bearerToken,
          );
      expect(result.isError, isTrue);
      expect(result.statusCode, anyOf(equals(400), equals(404)));
    });

    test('updateReceiptItem on unknown ID returns error', () async {
      final MaybeError<bool> result =
          await OpenPricesAPIClient.updateReceiptItem(
            999999999,
            parameters: UpdateReceiptItemParameters(status: 1),
            uriHelper: uriHelper,
            bearerToken: bearerToken,
          );
      expect(result.isError, isTrue);
    });

    test('deleteReceiptItem on unknown ID returns error', () async {
      final MaybeError<bool> result =
          await OpenPricesAPIClient.deleteReceiptItem(
            receiptItemId: 999999999,
            uriHelper: uriHelper,
            bearerToken: bearerToken,
          );
      expect(result.isError, isTrue);
    });
  });
}
