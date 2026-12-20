import 'dart:convert';

import 'package:http/http.dart';
import 'package:path/path.dart';

import 'prices/challenge.dart';
import 'prices/maybe_error.dart';
import 'prices/price.dart';
import 'prices/price_user.dart';
import 'prices/proof.dart';
import 'prices/get_challenges_parameters.dart';
import 'prices/get_challenges_result.dart';
import 'prices/get_locations_parameters.dart';
import 'prices/get_locations_result.dart';
import 'prices/get_parameters_helper.dart';
import 'prices/get_price_products_parameters.dart';
import 'prices/get_price_products_result.dart';
import 'prices/get_price_tags_parameters.dart';
import 'prices/get_price_tags_result.dart';
import 'prices/get_prices_parameters.dart';
import 'prices/get_prices_result.dart';
import 'prices/get_proofs_parameters.dart';
import 'prices/get_proofs_result.dart';
import 'prices/get_receipt_items_parameters.dart';
import 'prices/get_receipt_items_result.dart';
import 'prices/get_users_parameters.dart';
import 'prices/get_users_result.dart';
import 'prices/location.dart';
import 'prices/location_osm_type.dart';
import 'prices/price_product.dart';
import 'prices/price_tag.dart';
import 'prices/price_total_stats.dart';
import 'prices/receipt_item.dart';
import 'prices/session.dart';
import 'prices/create_price_tag_parameters.dart';
import 'prices/create_proof_parameters.dart';
import 'prices/create_receipt_item_parameters.dart';
import 'prices/update_price_parameters.dart';
import 'prices/update_price_tag_parameters.dart';
import 'prices/update_proof_parameters.dart';
import 'prices/update_receipt_item_parameters.dart';
import 'utils/api_version.dart';
import 'utils/http_helper.dart';
import 'utils/open_food_api_configuration.dart';
import 'utils/uri_helper.dart';
import 'utils/uri_reader.dart';

/// Client calls of the Open Prices API.
///
/// cf. https://prices.openfoodfacts.org/api/docs
class OpenPricesAPIClient {
  OpenPricesAPIClient._();

  static const ApiVersion defaultVersion = ApiVersion(1);

  /// Status when the server is running (cf. [getStatus]).
  static const String statusRunning = 'running';

  /// Subdomain of the Prices API.
  static const String _subdomain = 'prices';

  /// Host of the Elastic Search API.
  static String _getHost(UriProductHelper uriHelper) =>
      uriHelper.getHost(_subdomain);

  static Uri getUri({
    required String path,
    Map<String, dynamic>? queryParameters,
    UriProductHelper uriHelper = uriHelperFoodProd,
    bool? addUserAgentParameters,
  }) => uriHelper.getUri(
    path: path,
    queryParameters: queryParameters,
    forcedHost: _getHost(uriHelper),
    addUserAgentParameters: addUserAgentParameters,
  );

  static Uri getApiUri(
    String subpath, {
    Map<String, dynamic>? queryParameters,
    required UriProductHelper uriHelper,
    required ApiVersion version,
  }) => getUri(
    path: version.getApiPath(subpath),
    queryParameters: queryParameters,
    uriHelper: uriHelper,
  );

  static Future<MaybeError<PriceUser>> getUser(
    String username, {
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
  }) async {
    final Uri uri = getApiUri(
      'users/${Uri.encodeComponent(username)}',
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doGetRequest(
      uri,
      uriHelper: uriHelper,
    );
    try {
      if (response.statusCode == 200) {
        final dynamic decodedResponse = HttpHelper().jsonDecodeUtf8(response);
        return MaybeError<PriceUser>.value(PriceUser.fromJson(decodedResponse));
      }
    } catch (e) {
      //
    }
    return MaybeError<PriceUser>.responseError(response);
  }

  static Future<MaybeError<GetPricesResult>> getPrices(
    GetPricesParameters parameters, {
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
    String? bearerToken,
  }) async {
    final Uri uri = getApiUri(
      'prices',
      queryParameters: parameters.getQueryParameters(),
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doGetRequest(
      uri,
      uriHelper: uriHelper,
      bearerToken: bearerToken,
    );
    if (response.statusCode == 200) {
      try {
        final dynamic decodedResponse = HttpHelper().jsonDecodeUtf8(response);
        return MaybeError<GetPricesResult>.value(
          GetPricesResult.fromJson(decodedResponse),
        );
      } catch (e) {
        //
      }
    }
    return MaybeError<GetPricesResult>.responseError(response);
  }

  /// Gets a price.
  static Future<MaybeError<Price>> getPrice(
    int priceId, {
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
  }) async {
    final Uri uri = getApiUri(
      'prices/$priceId',
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doGetRequest(
      uri,
      uriHelper: uriHelper,
    );
    if (response.statusCode == 200) {
      try {
        final dynamic decodedResponse = HttpHelper().jsonDecodeUtf8(response);
        return MaybeError<Price>.value(Price.fromJson(decodedResponse));
      } catch (e) {
        //
      }
    }
    return MaybeError<Price>.responseError(response);
  }

  static Future<MaybeError<Location>> getOSMLocation({
    required int locationOSMId,
    required LocationOSMType locationOSMType,
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
  }) async {
    final Uri uri = getApiUri(
      'locations/osm/${Uri.encodeComponent(locationOSMType.offTag)}/$locationOSMId',
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doGetRequest(
      uri,
      uriHelper: uriHelper,
    );
    if (response.statusCode == 200) {
      try {
        final dynamic decodedResponse = HttpHelper().jsonDecodeUtf8(response);
        return MaybeError<Location>.value(Location.fromJson(decodedResponse));
      } catch (e) {
        //
      }
    }
    return MaybeError<Location>.responseError(response);
  }

  static Future<MaybeError<GetLocationsResult>> getLocations(
    GetLocationsParameters parameters, {
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
    String? bearerToken,
  }) async {
    final Uri uri = getApiUri(
      'locations',
      queryParameters: parameters.getQueryParameters(),
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doGetRequest(
      uri,
      uriHelper: uriHelper,
      bearerToken: bearerToken,
    );
    if (response.statusCode == 200) {
      try {
        final dynamic decodedResponse = HttpHelper().jsonDecodeUtf8(response);
        return MaybeError<GetLocationsResult>.value(
          GetLocationsResult.fromJson(decodedResponse),
        );
      } catch (e) {
        //
      }
    }
    return MaybeError<GetLocationsResult>.responseError(response);
  }

  static Future<MaybeError<Location>> getLocation(
    int locationId, {
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
  }) async {
    final Uri uri = getApiUri(
      'locations/$locationId',
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doGetRequest(
      uri,
      uriHelper: uriHelper,
    );
    if (response.statusCode == 200) {
      try {
        final dynamic decodedResponse = HttpHelper().jsonDecodeUtf8(response);
        return MaybeError<Location>.value(Location.fromJson(decodedResponse));
      } catch (e) {
        //
      }
    }
    return MaybeError<Location>.responseError(response);
  }

  static Future<MaybeError<GetChallengesResult>> getChallenges(
    GetChallengesParameters parameters, {
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
  }) async {
    final Uri uri = getApiUri(
      'challenges',
      queryParameters: parameters.getQueryParameters(),
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doGetRequest(
      uri,
      uriHelper: uriHelper,
    );
    if (response.statusCode == 200) {
      try {
        final dynamic decodedResponse = HttpHelper().jsonDecodeUtf8(response);
        return MaybeError<GetChallengesResult>.value(
          GetChallengesResult.fromJson(decodedResponse),
        );
      } catch (e) {
        return MaybeError<GetChallengesResult>.unreadableResponse(response);
      }
    }
    return MaybeError<GetChallengesResult>.responseError(response);
  }

  static Future<MaybeError<Challenge>> getChallenge(
    int challengeId, {
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
  }) async {
    final Uri uri = getApiUri(
      'challenges/$challengeId',
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doGetRequest(
      uri,
      uriHelper: uriHelper,
    );
    if (response.statusCode == 200) {
      try {
        final dynamic decodedResponse = HttpHelper().jsonDecodeUtf8(response);
        return MaybeError<Challenge>.value(Challenge.fromJson(decodedResponse));
      } catch (e) {
        return MaybeError<Challenge>.unreadableResponse(response);
      }
    }
    return MaybeError<Challenge>.responseError(response);
  }

  static Future<MaybeError<GetPriceProductsResult>> getPriceProducts(
    GetPriceProductsParameters parameters, {
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
    String? bearerToken,
  }) async {
    final Uri uri = getApiUri(
      'products',
      queryParameters: parameters.getQueryParameters(),
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doGetRequest(
      uri,
      uriHelper: uriHelper,
      bearerToken: bearerToken,
    );
    if (response.statusCode == 200) {
      try {
        final dynamic decodedResponse = HttpHelper().jsonDecodeUtf8(response);
        return MaybeError<GetPriceProductsResult>.value(
          GetPriceProductsResult.fromJson(decodedResponse),
        );
      } catch (e) {
        //
      }
    }
    return MaybeError<GetPriceProductsResult>.responseError(response);
  }

  static Future<MaybeError<PriceProduct>> getPriceProductById(
    int productId, {
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
  }) async {
    final Uri uri = getApiUri(
      'products/$productId',
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doGetRequest(
      uri,
      uriHelper: uriHelper,
    );
    if (response.statusCode == 200) {
      try {
        final dynamic decodedResponse = HttpHelper().jsonDecodeUtf8(response);
        return MaybeError<PriceProduct>.value(
          PriceProduct.fromJson(decodedResponse),
        );
      } catch (e) {
        //
      }
    }
    return MaybeError<PriceProduct>.responseError(response);
  }

  static Future<MaybeError<PriceProduct>> getPriceProductByCode(
    String productCode, {
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
  }) async {
    final Uri uri = getApiUri(
      'products/code/${Uri.encodeComponent(productCode)}',
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doGetRequest(
      uri,
      uriHelper: uriHelper,
    );
    if (response.statusCode == 200) {
      try {
        final dynamic decodedResponse = HttpHelper().jsonDecodeUtf8(response);
        return MaybeError<PriceProduct>.value(
          PriceProduct.fromJson(decodedResponse),
        );
      } catch (e) {
        //
      }
    }
    return MaybeError<PriceProduct>.responseError(response);
  }

  /// Returns the status of the server.
  ///
  /// Expected value: [statusRunning]
  /// cf. https://prices.openfoodfacts.org/api/docs#/default/status_endpoint_api_v1_status_get
  static Future<MaybeError<String>> getStatus({
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
  }) async {
    final Uri uri = getApiUri('status', uriHelper: uriHelper, version: version);
    final Response response = await HttpHelper().doGetRequest(
      uri,
      uriHelper: uriHelper,
    );
    if (response.statusCode == 200) {
      try {
        final dynamic decodedResponse = HttpHelper().jsonDecodeUtf8(response);
        return MaybeError<String>.value(decodedResponse['status']!);
      } catch (e) {
        //
      }
    }
    return MaybeError<String>.responseError(response);
  }

  /// Authentication: provide username/password and get a bearer token in return.
  ///
  /// [username]: Open Food Facts user_id (not email)
  /// [password]: user password (clear text, but HTTPS encrypted)
  /// A token is returned. If the set_cookie parameter is set to 1, the token is also set as a cookie named "session" in the response.
  /// To authenticate, you can either:
  /// - use the Authorization header with the Bearer scheme, e.g.: "Authorization: bearer token"
  /// - use the session cookie, e.g.: "Cookie: session=token"
  static Future<MaybeError<String>> getAuthenticationToken({
    required String username,
    required String password,
    bool setCookie = false,
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
  }) async {
    final Uri uri = getApiUri(
      'auth${setCookie ? '?set_cookie=1' : ''}',
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await post(
      uri,
      body: <String, String>{'username': username, 'password': password},
    );
    if (response.statusCode == 200) {
      try {
        final dynamic decodedResponse = HttpHelper().jsonDecodeUtf8(response);
        return MaybeError<String>.value(decodedResponse['access_token']);
      } catch (e) {
        //
      }
    }
    return MaybeError<String>.responseError(response);
  }

  /// Returns the session details related to this [bearerToken].
  static Future<MaybeError<Session>> getUserSession({
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
    required String bearerToken,
  }) async {
    final Uri uri = getApiUri(
      'session',
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doGetRequest(
      uri,
      uriHelper: uriHelper,
      bearerToken: bearerToken,
    );
    if (response.statusCode == 200) {
      try {
        final Map<String, dynamic> json = HttpHelper().jsonDecodeUtf8(response);
        return MaybeError<Session>.value(Session.fromJson(json));
      } catch (e) {
        //
      }
    }
    return MaybeError<Session>.responseError(response);
  }

  /// Deletes a user session.
  ///
  /// Returns true if successful.
  static Future<MaybeError<bool>> deleteUserSession({
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
    required String bearerToken,
  }) async {
    final Uri uri = getApiUri(
      'session',
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doDeleteRequest(
      uri,
      uriHelper: uriHelper,
      bearerToken: bearerToken,
    );
    if (response.statusCode == 204) {
      return MaybeError<bool>.value(true);
    }
    return MaybeError<bool>.responseError(response);
  }

  /// Adds a price. Returns an error, or either the added price or null.
  ///
  /// Returned price can be null if we cannot decode it (but the status code is
  /// good enough to say "price added!", even if we have trouble decoding the
  /// price).
  static Future<MaybeError<Price?>> createPrice({
    required Price price,
    required String bearerToken,
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
  }) async {
    final Uri uri = getApiUri('prices', uriHelper: uriHelper, version: version);
    final Map<String, dynamic> body = <String, dynamic>{
      'price': price.price,
      'currency': price.currency.name,
      'date': GetParametersHelper.formatDate(price.date),
      if (price.productCode != null) 'product_code': price.productCode,
      if (price.productName != null) 'product_name': price.productName,
      if (price.categoryTag != null) 'category_tag': price.categoryTag,
      if (price.labelsTags != null) 'labels_tags': price.labelsTags,
      if (price.originsTags != null) 'origins_tags': price.originsTags,
      if (price.proofId != null) 'proof_id': price.proofId,
      if (price.pricePer != null) 'price_per': price.pricePer!.offTag,
      if (price.priceWithoutDiscount != null)
        'price_without_discount': price.priceWithoutDiscount,
      if (price.priceIsDiscounted != null)
        'price_is_discounted': price.priceIsDiscounted,
      if (price.discountType != null)
        'discount_type': price.discountType!.offTag,
      if (price.locationOSMId != null) 'location_osm_id': price.locationOSMId,
      if (price.locationOSMType != null)
        'location_osm_type': price.locationOSMType!.offTag,
      if (price.receiptQuantity != null)
        'receipt_quantity': price.receiptQuantity,
      if (price.locationId != null) 'location_id': price.locationId,
      if (price.type != null) 'type': price.type!.offTag,
      if (price.ownerComment != null) 'owner_comment': price.ownerComment,
    };
    final Response response = await HttpHelper().doPostJsonRequest(
      uri,
      jsonEncode(body),
      uriHelper: uriHelper,
      bearerToken: bearerToken,
    );
    if (response.statusCode == 201) {
      try {
        final Map<String, dynamic> json = HttpHelper().jsonDecodeUtf8(response);
        return MaybeError<Price>.value(Price.fromJson(json));
      } catch (e) {
        return MaybeError<Price>.unreadableResponse(response);
      }
    }
    return MaybeError<Price>.responseError(response);
  }

  /// Updates a price.
  ///
  /// This endpoint requires authentication.
  /// A user can update only owned prices.
  static Future<MaybeError<bool>> updatePrice(
    int priceId, {
    required UpdatePriceParameters parameters,
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
    required String bearerToken,
  }) async {
    final Uri uri = getApiUri(
      'prices/$priceId',
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doPatchRequest(
      uri,
      parameters.toJson(),
      null,
      uriHelper: uriHelper,
      bearerToken: bearerToken,
      addUserAgentParameters: false,
    );
    if (response.statusCode == 200) {
      return MaybeError<bool>.value(true);
    }
    return MaybeError<bool>.responseError(response);
  }

  /// Deletes a price.
  /// A user can delete only owned prices.
  /// Returns true if successful.
  static Future<MaybeError<bool>> deletePrice({
    required int priceId,
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
    required String bearerToken,
  }) async {
    final Uri uri = getApiUri(
      'prices/$priceId',
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doDeleteRequest(
      uri,
      uriHelper: uriHelper,
      bearerToken: bearerToken,
    );
    if (response.statusCode == 204) {
      return MaybeError<bool>.value(true);
    }
    return MaybeError<bool>.responseError(response);
  }

  /// Get user proofs.
  static Future<MaybeError<GetProofsResult>> getProofs(
    GetProofsParameters parameters, {
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
    required String bearerToken,
  }) async {
    final Uri uri = getApiUri(
      'proofs',
      queryParameters: parameters.getQueryParameters(),
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doGetRequest(
      uri,
      uriHelper: uriHelper,
      bearerToken: bearerToken,
    );
    if (response.statusCode == 200) {
      try {
        final dynamic decodedResponse = HttpHelper().jsonDecodeUtf8(response);
        return MaybeError<GetProofsResult>.value(
          GetProofsResult.fromJson(decodedResponse),
        );
      } catch (e) {
        //
      }
    }
    return MaybeError<GetProofsResult>.responseError(response);
  }

  /// Uploads a proof.
  ///
  /// Returns the proof uploaded on the server.
  /// The returned status code will be
  /// * 201 for a proof created on the server
  /// * 200 for a proof that already existed on the server
  static Future<MaybeError<Proof>> uploadProof({
    required Uri imageUri,
    required MediaType mediaType,
    required CreateProofParameters createProofParameters,
    required String bearerToken,
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
  }) async {
    final Uri uri = getApiUri(
      'proofs/upload',
      uriHelper: uriHelper,
      version: version,
    );

    final MultipartRequest request = MultipartRequest('POST', uri);
    request.headers.addAll({
      'Authorization': 'bearer $bearerToken',
      'Content-Type': 'multipart/form-data',
    });
    request.fields.addAll(createProofParameters.toData());
    final List<int> fileBytes = await UriReader.instance.readAsBytes(imageUri);
    final String filename = basename(imageUri.toString());
    final MultipartFile multipartFile = MultipartFile.fromBytes(
      'file',
      fileBytes,
      filename: filename,
      contentType: mediaType,
    );
    request.files.add(multipartFile);

    final StreamedResponse response = await request.send();

    final String responseBody = await HttpHelper().extractResponseAsString(
      response,
    );
    // 201: created, 200: already existing
    if (response.statusCode == 200 || response.statusCode == 201) {
      try {
        final Map<String, dynamic> json = HttpHelper().jsonDecode(responseBody);
        return MaybeError<Proof>.value(
          Proof.fromJson(json),
          statusCode: response.statusCode,
        );
      } catch (e) {
        //
      }
    }
    return MaybeError<Proof>.error(
      error: responseBody,
      statusCode: response.statusCode,
    );
  }

  /// Get user proof by id.
  static Future<MaybeError<Proof>> getProof(
    int proofId, {
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
    required String bearerToken,
  }) async {
    final Uri uri = getApiUri(
      'proofs/$proofId',
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doGetRequest(
      uri,
      uriHelper: uriHelper,
      bearerToken: bearerToken,
    );
    if (response.statusCode == 200) {
      try {
        final dynamic decodedResponse = HttpHelper().jsonDecodeUtf8(response);
        return MaybeError<Proof>.value(Proof.fromJson(decodedResponse));
      } catch (e) {
        //
      }
    }
    return MaybeError<Proof>.responseError(response);
  }

  /// Updates a proof.
  ///
  /// This endpoint requires authentication.
  /// A user can update only owned proofs.
  static Future<MaybeError<bool>> updateProof(
    int proofId, {
    required UpdateProofParameters parameters,
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
    required String bearerToken,
  }) async {
    final Uri uri = getApiUri(
      'proofs/$proofId',
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doPatchRequest(
      uri,
      parameters.toJson(),
      null,
      uriHelper: uriHelper,
      bearerToken: bearerToken,
      addUserAgentParameters: false,
    );
    if (response.statusCode == 200) {
      return MaybeError<bool>.value(true);
    }
    return MaybeError<bool>.responseError(response);
  }

  /// Deletes a proof.
  ///
  /// A user can delete only owned proofs.
  /// Can delete only proofs that are not associated with prices.
  /// A moderator can delete not owned proofs.
  /// Returns true if successful.
  static Future<MaybeError<bool>> deleteProof({
    required int proofId,
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
    required String bearerToken,
  }) async {
    final Uri uri = getApiUri(
      'proofs/$proofId',
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doDeleteRequest(
      uri,
      uriHelper: uriHelper,
      bearerToken: bearerToken,
    );
    if (response.statusCode == 204) {
      return MaybeError<bool>.value(true);
    }
    return MaybeError<bool>.responseError(response);
  }

  static Future<MaybeError<GetUsersResult>> getUsers(
    GetUsersParameters parameters, {
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
    String? bearerToken,
  }) async {
    final Uri uri = getApiUri(
      'users',
      queryParameters: parameters.getQueryParameters(),
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doGetRequest(
      uri,
      uriHelper: uriHelper,
      bearerToken: bearerToken,
    );
    if (response.statusCode == 200) {
      try {
        final dynamic decodedResponse = HttpHelper().jsonDecodeUtf8(response);
        return MaybeError<GetUsersResult>.value(
          GetUsersResult.fromJson(decodedResponse),
        );
      } catch (e) {
        //
      }
    }
    return MaybeError<GetUsersResult>.responseError(response);
  }

  /// Returns the total stats.
  static Future<MaybeError<PriceTotalStats>> getStats({
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
  }) async {
    final Uri uri = getApiUri('stats', uriHelper: uriHelper, version: version);
    final Response response = await HttpHelper().doGetRequest(
      uri,
      uriHelper: uriHelper,
    );
    if (response.statusCode == 200) {
      try {
        final dynamic decodedResponse = HttpHelper().jsonDecodeUtf8(response);
        return MaybeError<PriceTotalStats>.value(
          PriceTotalStats.fromJson(decodedResponse),
        );
      } catch (e) {
        //
      }
    }
    return MaybeError<PriceTotalStats>.responseError(response);
  }

  /// Gets price tags according to the query parameters.
  ///
  /// cf. https://prices.openfoodfacts.org/api/docs
  static Future<MaybeError<GetPriceTagsResult>> getPriceTags(
    GetPriceTagsParameters parameters, {
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
    String? bearerToken,
  }) async {
    final Uri uri = getApiUri(
      'price-tags',
      queryParameters: parameters.getQueryParameters(),
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doGetRequest(
      uri,
      uriHelper: uriHelper,
      bearerToken: bearerToken,
    );
    if (response.statusCode == 200) {
      try {
        final dynamic decodedResponse = HttpHelper().jsonDecodeUtf8(response);
        return MaybeError<GetPriceTagsResult>.value(
          GetPriceTagsResult.fromJson(decodedResponse),
        );
      } catch (e) {
        //
      }
    }
    return MaybeError<GetPriceTagsResult>.responseError(response);
  }

  /// Gets a price tag.
  ///
  /// cf. https://prices.openfoodfacts.org/api/docs
  static Future<MaybeError<PriceTag>> getPriceTag(
    int priceTagId, {
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
    String? bearerToken,
  }) async {
    final Uri uri = getApiUri(
      'price-tags/$priceTagId',
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doGetRequest(
      uri,
      uriHelper: uriHelper,
      bearerToken: bearerToken,
    );
    if (response.statusCode == 200) {
      try {
        final dynamic decodedResponse = HttpHelper().jsonDecodeUtf8(response);
        return MaybeError<PriceTag>.value(PriceTag.fromJson(decodedResponse));
      } catch (e) {
        //
      }
    }
    return MaybeError<PriceTag>.responseError(response);
  }

  /// Creates a price tag. Returns an error, or either the created price tag or
  /// null.
  ///
  /// This endpoint requires authentication.
  /// Expects HTTP 201. The returned price tag can be null if we cannot decode it
  /// (the 201 status code is good enough to say "price tag created!", even if
  /// we have trouble decoding the response body).
  /// The `bounding_box` coordinates are ordered `[y_min, x_min, y_max, x_max]`, not x/y first.
  ///
  /// cf. https://prices.openfoodfacts.org/api/docs
  static Future<MaybeError<PriceTag?>> createPriceTag({
    required CreatePriceTagParameters parameters,
    required String bearerToken,
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
  }) async {
    final Uri uri = getApiUri(
      'price-tags',
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doPostJsonRequest(
      uri,
      jsonEncode(parameters.toJson()),
      uriHelper: uriHelper,
      bearerToken: bearerToken,
    );
    if (response.statusCode == 201) {
      try {
        final Map<String, dynamic> json = HttpHelper().jsonDecodeUtf8(response);
        return MaybeError<PriceTag>.value(PriceTag.fromJson(json));
      } catch (e) {
        return MaybeError<PriceTag>.unreadableResponse(response);
      }
    }
    return MaybeError<PriceTag>.responseError(response);
  }

  /// Partially updates a price tag.
  ///
  /// This endpoint requires authentication.
  /// Changing the bounding box causes the server to re-run extraction.
  /// The server returns the updated price tag, which is discarded here; call
  /// [getPriceTag] to read the new state.
  ///
  /// cf. https://prices.openfoodfacts.org/api/docs
  static Future<MaybeError<bool>> updatePriceTag(
    int priceTagId, {
    required UpdatePriceTagParameters parameters,
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
    required String bearerToken,
  }) async {
    final Uri uri = getApiUri(
      'price-tags/$priceTagId',
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doPatchRequest(
      uri,
      parameters.toJson(),
      null,
      uriHelper: uriHelper,
      bearerToken: bearerToken,
      addUserAgentParameters: false,
    );
    if (response.statusCode == 200) {
      return MaybeError<bool>.value(true);
    }
    return MaybeError<bool>.responseError(response);
  }

  /// Soft-deletes a price tag.
  ///
  /// This endpoint requires authentication.
  /// The server answers 403 when the tag has a linked price, and the tag is not
  /// removed (it keeps status 0).
  /// Returns true if successful (HTTP 204).
  ///
  /// cf. https://prices.openfoodfacts.org/api/docs
  static Future<MaybeError<bool>> deletePriceTag({
    required int priceTagId,
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
    required String bearerToken,
  }) async {
    final Uri uri = getApiUri(
      'price-tags/$priceTagId',
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doDeleteRequest(
      uri,
      uriHelper: uriHelper,
      bearerToken: bearerToken,
    );
    if (response.statusCode == 204) {
      return MaybeError<bool>.value(true);
    }
    return MaybeError<bool>.responseError(response);
  }

  /// Gets receipt items according to the query parameters.
  ///
  /// cf. https://prices.openfoodfacts.org/api/docs
  static Future<MaybeError<GetReceiptItemsResult>> getReceiptItems(
    GetReceiptItemsParameters parameters, {
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
    String? bearerToken,
  }) async {
    final Uri uri = getApiUri(
      'receipt-items',
      queryParameters: parameters.getQueryParameters(),
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doGetRequest(
      uri,
      uriHelper: uriHelper,
      bearerToken: bearerToken,
    );
    if (response.statusCode == 200) {
      try {
        final dynamic decodedResponse = HttpHelper().jsonDecodeUtf8(response);
        return MaybeError<GetReceiptItemsResult>.value(
          GetReceiptItemsResult.fromJson(decodedResponse),
        );
      } catch (e) {
        //
      }
    }
    return MaybeError<GetReceiptItemsResult>.responseError(response);
  }

  /// Gets a receipt item.
  ///
  /// cf. https://prices.openfoodfacts.org/api/docs
  static Future<MaybeError<ReceiptItem>> getReceiptItem(
    int receiptItemId, {
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
    String? bearerToken,
  }) async {
    final Uri uri = getApiUri(
      'receipt-items/$receiptItemId',
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doGetRequest(
      uri,
      uriHelper: uriHelper,
      bearerToken: bearerToken,
    );
    if (response.statusCode == 200) {
      try {
        final dynamic decodedResponse = HttpHelper().jsonDecodeUtf8(response);
        return MaybeError<ReceiptItem>.value(
          ReceiptItem.fromJson(decodedResponse),
        );
      } catch (e) {
        //
      }
    }
    return MaybeError<ReceiptItem>.responseError(response);
  }

  /// Creates a receipt item. Returns an error, or either the created receipt
  /// item or null.
  ///
  /// This endpoint requires authentication.
  /// Expects HTTP 201. The returned receipt item can be null if we cannot
  /// decode it (the 201 status code is good enough to say "receipt item
  /// created!", even if we have trouble decoding the response body).
  ///
  /// cf. https://prices.openfoodfacts.org/api/docs
  static Future<MaybeError<ReceiptItem?>> createReceiptItem({
    required CreateReceiptItemParameters parameters,
    required String bearerToken,
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
  }) async {
    final Uri uri = getApiUri(
      'receipt-items',
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doPostJsonRequest(
      uri,
      jsonEncode(parameters.toJson()),
      uriHelper: uriHelper,
      bearerToken: bearerToken,
    );
    if (response.statusCode == 201) {
      try {
        final Map<String, dynamic> json = HttpHelper().jsonDecodeUtf8(response);
        return MaybeError<ReceiptItem>.value(ReceiptItem.fromJson(json));
      } catch (e) {
        return MaybeError<ReceiptItem>.unreadableResponse(response);
      }
    }
    return MaybeError<ReceiptItem>.responseError(response);
  }

  /// Partially updates a receipt item.
  ///
  /// This endpoint requires authentication.
  /// The server returns the updated receipt item, which is discarded here; call
  /// [getReceiptItem] to read the new state.
  ///
  /// cf. https://prices.openfoodfacts.org/api/docs
  static Future<MaybeError<bool>> updateReceiptItem(
    int receiptItemId, {
    required UpdateReceiptItemParameters parameters,
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
    required String bearerToken,
  }) async {
    final Uri uri = getApiUri(
      'receipt-items/$receiptItemId',
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doPatchRequest(
      uri,
      parameters.toJson(),
      null,
      uriHelper: uriHelper,
      bearerToken: bearerToken,
      addUserAgentParameters: false,
    );
    if (response.statusCode == 200) {
      return MaybeError<bool>.value(true);
    }
    return MaybeError<bool>.responseError(response);
  }

  /// Hard-deletes a receipt item.
  ///
  /// This endpoint requires authentication.
  /// Unlike price tags (which are soft-deleted by setting status to 0),
  /// receipt items are permanently deleted.
  /// Returns true if successful (HTTP 204).
  ///
  /// cf. https://prices.openfoodfacts.org/api/docs
  static Future<MaybeError<bool>> deleteReceiptItem({
    required int receiptItemId,
    UriProductHelper uriHelper = uriHelperFoodProd,
    ApiVersion version = defaultVersion,
    required String bearerToken,
  }) async {
    final Uri uri = getApiUri(
      'receipt-items/$receiptItemId',
      uriHelper: uriHelper,
      version: version,
    );
    final Response response = await HttpHelper().doDeleteRequest(
      uri,
      uriHelper: uriHelper,
      bearerToken: bearerToken,
    );
    if (response.statusCode == 204) {
      return MaybeError<bool>.value(true);
    }
    return MaybeError<bool>.responseError(response);
  }
}
