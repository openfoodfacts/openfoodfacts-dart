import 'package:http/http.dart' as http;
import 'package:openfoodfacts/openfoodfacts.dart';

class MockHttpHelper extends HttpHelper {
  MockHttpHelper() : super.internal();

  String? lastMethod;
  Uri? lastUri;
  String? lastJsonBody;
  Map<String, dynamic>? lastBodyMap;
  String? lastBearerToken;
  bool? lastAddUserAgentParameters;
  http.Response responseToReturn = http.Response('{}', 200);

  @override
  Future<http.Response> doPostJsonRequest(
    Uri uri,
    String jsonBody, {
    required UriHelper uriHelper,
    required String bearerToken,
  }) async {
    lastMethod = 'POST';
    lastUri = uri;
    lastJsonBody = jsonBody;
    lastBearerToken = bearerToken;
    return responseToReturn;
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
    lastMethod = 'PATCH';
    lastUri = uri;
    lastBodyMap = body;
    lastBearerToken = bearerToken;
    lastAddUserAgentParameters = addUserAgentParameters;
    return responseToReturn;
  }

  @override
  Future<http.Response> doDeleteRequest(
    Uri uri, {
    User? user,
    required UriHelper uriHelper,
    String? bearerToken,
  }) async {
    lastMethod = 'DELETE';
    lastUri = uri;
    lastBearerToken = bearerToken;
    return responseToReturn;
  }
}
