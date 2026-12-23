import 'package:http/http.dart' as http;
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:test/test.dart';

import 'test_constants.dart';

class _FailOnRequestHttpHelper extends HttpHelper {
  _FailOnRequestHttpHelper() : super.internal();

  bool called = false;

  @override
  Future<http.Response> doPostRequest(
    Uri uri,
    Map<String, String> body,
    User? user, {
    required UriHelper uriHelper,
    required bool addCredentialsToBody,
    bool addCredentialsToHeader = false,
  }) async {
    called = true;
    throw StateError('HTTP request should not be sent for blank barcode');
  }
}

void main() {
  OpenFoodAPIConfiguration.userAgent = TestConstants.TEST_USER_AGENT;

  group('Status.isInvalidCode', () {
    test('returns true for invalidCodeErrorMessage', () {
      final Status status = Status(
        status: 0,
        statusVerbose: Status.invalidCodeErrorMessage,
      );
      expect(status.isInvalidCode(), isTrue);
    });

    test('returns true when parsed from API response', () {
      final Status status = Status.fromApiResponse(
        '{"status":0,"status_verbose":"no code or invalid code"}',
      );
      expect(status.status, 0);
      expect(status.statusVerbose, Status.invalidCodeErrorMessage);
      expect(status.isInvalidCode(), isTrue);
    });

    test('returns false for other statusVerbose values', () {
      expect(
        Status(status: 1, statusVerbose: 'fields saved').isInvalidCode(),
        isFalse,
      );
      expect(
        Status(
          status: 0,
          statusVerbose: Status.wrongUserOrPasswordErrorMessage,
        ).isInvalidCode(),
        isFalse,
      );
      expect(Status(status: 0).isInvalidCode(), isFalse);
    });
  });

  group('OpenFoodAPIClient.saveProduct blank barcode guard', () {
    late HttpHelper originalHttpHelper;
    late _FailOnRequestHttpHelper fakeHttpHelper;

    setUp(() {
      originalHttpHelper = HttpHelper.instance;
      fakeHttpHelper = _FailOnRequestHttpHelper();
      HttpHelper.instance = fakeHttpHelper;
    });

    tearDown(() {
      HttpHelper.instance = originalHttpHelper;
    });

    for (final String? blankBarcode in <String?>[null, '', '   ', '\t\n']) {
      test(
        'returns invalid code status without HTTP request for barcode=$blankBarcode',
        () async {
          final Status status = await OpenFoodAPIClient.saveProduct(
            TestConstants.TEST_USER,
            Product(barcode: blankBarcode),
            uriHelper: uriHelperFoodTest,
          );
          expect(fakeHttpHelper.called, isFalse);
          expect(status.status, 0);
          expect(status.statusVerbose, Status.invalidCodeErrorMessage);
          expect(status.isInvalidCode(), isTrue);
        },
      );
    }
  });
}
