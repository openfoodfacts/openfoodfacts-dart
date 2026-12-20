import 'dart:convert';

import 'package:http/http.dart' as http;

/// Supported logo asset categories in `openfoodfacts/brand-images`.
enum LogoCategory {
  /// Brand logos under `xx/brands/`.
  brands('brands'),

  /// Store logos under `xx/stores/`.
  stores('stores');

  const LogoCategory(this.manifestKey);

  /// Key used in the `index.json` manifest.
  final String manifestKey;
}

/// Format preference when resolving a brand or store logo URL.
enum LogoFormatPreference {
  /// Prefer vector `.svg` over raster formats (`.png`, `.jpg`), matching manifest defaults.
  preferSvg,

  /// Prefer raster formats (`.png`, `.jpg`) when an alternative exists in the manifest.
  preferPng,
}

/// Parsed `index.json` manifest produced by `openfoodfacts/brand-images`.
class TaxonomyLogoManifest {
  /// Creates an immutable logo manifest mapping normalized tags to relative asset paths.
  TaxonomyLogoManifest({
    this.version = 1,
    Map<String, String> brands = const <String, String>{},
    Map<String, String> stores = const <String, String>{},
    Map<String, String> brandsRaster = const <String, String>{},
    Map<String, String> storesRaster = const <String, String>{},
  }) : brands = Map<String, String>.unmodifiable(brands),
       stores = Map<String, String>.unmodifiable(stores),
       brandsRaster = Map<String, String>.unmodifiable(brandsRaster),
       storesRaster = Map<String, String>.unmodifiable(storesRaster);

  /// Parses a decoded JSON map from `index.json`.
  factory TaxonomyLogoManifest.fromJson(Map<String, dynamic> json) {
    Map<String, String> readMap(Object? raw) {
      if (raw is! Map) {
        return const <String, String>{};
      }
      final Map<String, String> out = <String, String>{};
      for (final MapEntry<Object?, Object?> entry in raw.entries) {
        if (entry.key is String && entry.value is String) {
          out[entry.key! as String] = entry.value! as String;
        }
      }
      return out;
    }

    final Object? rawRaster = json['raster'];
    final Map<String, dynamic> rasterMap = rawRaster is Map<String, dynamic>
        ? rawRaster
        : const <String, dynamic>{};

    return TaxonomyLogoManifest(
      version: json['version'] is int ? json['version'] as int : 1,
      brands: readMap(json['brands']),
      stores: readMap(json['stores']),
      brandsRaster: readMap(json['brands_raster'] ?? rasterMap['brands']),
      storesRaster: readMap(json['stores_raster'] ?? rasterMap['stores']),
    );
  }

  /// Manifest schema version.
  final int version;

  /// Normalized brand tag -> preferred relative asset path.
  final Map<String, String> brands;

  /// Normalized store tag -> preferred relative asset path.
  final Map<String, String> stores;

  /// Normalized brand tag -> raster fallback path when primary is `.svg`.
  final Map<String, String> brandsRaster;

  /// Normalized store tag -> raster fallback path when primary is `.svg`.
  final Map<String, String> storesRaster;

  /// Returns the relative path for [category] and normalized [normalizedTag], or `null`.
  String? lookupRelativePath(
    LogoCategory category,
    String normalizedTag, {
    LogoFormatPreference preference = LogoFormatPreference.preferSvg,
  }) {
    if (normalizedTag.isEmpty) {
      return null;
    }
    final Map<String, String> primary = category == LogoCategory.brands
        ? brands
        : stores;
    final String? primaryPath = primary[normalizedTag];
    if (primaryPath == null) {
      return null;
    }
    if (preference == LogoFormatPreference.preferPng &&
        primaryPath.toLowerCase().endsWith('.svg')) {
      final Map<String, String> raster = category == LogoCategory.brands
          ? brandsRaster
          : storesRaster;
      final String? rasterPath = raster[normalizedTag];
      if (rasterPath != null && rasterPath.isNotEmpty) {
        return rasterPath;
      }
    }
    return primaryPath;
  }
}

/// Resolves Open Food Facts brand and store tags to logo URLs via `brand-images`.
class TaxonomyLogoHelper {
  /// Creates a resolver configured with [baseUri] and optional [manifestUri]/[manifestPath].
  TaxonomyLogoHelper({
    Uri? baseUri,
    Uri? manifestUri,
    this.manifestPath = 'index.json',
    this.httpClient,
    TaxonomyLogoManifest? initialManifest,
  }) : baseUri = _ensureTrailingSlash(baseUri ?? defaultBaseUri),
       manifestUri =
           manifestUri ??
           (baseUri == null
               ? defaultManifestUri
               : _ensureTrailingSlash(baseUri).resolve(manifestPath)),
       _cachedManifest = initialManifest;

  /// Creates a resolver pre-seeded with an in-memory [manifest].
  TaxonomyLogoHelper.fromManifest(
    TaxonomyLogoManifest manifest, {
    Uri? baseUri,
    Uri? manifestUri,
    String manifestPath = 'index.json',
  }) : this(
         baseUri: baseUri,
         manifestUri: manifestUri,
         manifestPath: manifestPath,
         initialManifest: manifest,
       );

  /// Default base URL pointing at `openfoodfacts/brand-images` raw assets on GitHub.
  static final Uri defaultBaseUri = Uri.parse(
    'https://raw.githubusercontent.com/openfoodfacts/brand-images/main/',
  );

  /// Default URL where `generate-docs.yml` publishes `index.json` via GitHub Pages.
  static final Uri defaultManifestUri = Uri.parse(
    'https://openfoodfacts.github.io/brand-images/index.json',
  );

  /// Base URL where `xx/{brands,stores}/...` assets live.
  final Uri baseUri;

  /// Full URL used to fetch `index.json`.
  final Uri manifestUri;

  /// Relative path to the manifest JSON file under [baseUri] when using a custom [baseUri].
  final String manifestPath;

  /// Optional HTTP client injected for testing or shared connection pooling.
  final http.Client? httpClient;

  TaxonomyLogoManifest? _cachedManifest;

  static final RegExp _langPrefixRegex = RegExp(r'^[a-z]{2,3}:');
  static final RegExp _apostropheRegex = RegExp(r"['’`]");
  static final RegExp _nonAlnumRegex = RegExp(r'[^a-z0-9]+');
  static final RegExp _trimHyphensRegex = RegExp(r'^-+|-+$');

  static const Map<String, String> _diacriticsMap = <String, String>{
    'à': 'a',
    'á': 'a',
    'â': 'a',
    'ã': 'a',
    'ä': 'a',
    'å': 'a',
    'æ': 'ae',
    'ç': 'c',
    'è': 'e',
    'é': 'e',
    'ê': 'e',
    'ë': 'e',
    'ì': 'i',
    'í': 'i',
    'î': 'i',
    'ï': 'i',
    'ñ': 'n',
    'ò': 'o',
    'ó': 'o',
    'ô': 'o',
    'õ': 'o',
    'ö': 'o',
    'ø': 'o',
    'œ': 'oe',
    'ù': 'u',
    'ú': 'u',
    'û': 'u',
    'ü': 'u',
    'ý': 'y',
    'ÿ': 'y',
    'ß': 'ss',
  };

  /// Returns `true` if a manifest has already been loaded and cached.
  bool get hasCachedManifest => _cachedManifest != null;

  /// Clears any cached [TaxonomyLogoManifest].
  void clearCache() {
    _cachedManifest = null;
  }

  /// Normalizes a raw brand or store tag (e.g. `xx:nutella`, `Nutella`, `L'Oréal`) into a slug.
  static String normalizeTag(String rawTag) {
    final String trimmed = rawTag.trim().toLowerCase();
    if (trimmed.isEmpty) {
      return '';
    }
    final String withoutLang = trimmed
        .replaceFirst(_langPrefixRegex, '')
        .trim();
    if (withoutLang.isEmpty) {
      return '';
    }
    final StringBuffer asciiBuffer = StringBuffer();
    for (int i = 0; i < withoutLang.length; i++) {
      final String ch = withoutLang[i];
      asciiBuffer.write(_diacriticsMap[ch] ?? ch);
    }
    final String noApostrophes = asciiBuffer.toString().replaceAll(
      _apostropheRegex,
      '',
    );
    final String slug = noApostrophes
        .replaceAll(_nonAlnumRegex, '-')
        .replaceAll(_trimHyphensRegex, '');
    return slug;
  }

  /// Loads and caches the manifest from `baseUri/manifestPath`.
  Future<TaxonomyLogoManifest> loadManifest({bool forceRefresh = false}) async {
    if (!forceRefresh && _cachedManifest != null) {
      return _cachedManifest!;
    }
    final http.Client client = httpClient ?? http.Client();
    final bool ownsClient = httpClient == null;
    try {
      final http.Response response = await client.get(manifestUri);
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw http.ClientException(
          'Failed to load logo manifest (${response.statusCode})',
          manifestUri,
        );
      }
      final Object? decoded = jsonDecode(response.body);
      if (decoded is! Map<String, dynamic>) {
        throw const FormatException(
          'Logo manifest JSON root must be an object',
        );
      }
      final TaxonomyLogoManifest manifest = TaxonomyLogoManifest.fromJson(
        decoded,
      );
      _cachedManifest = manifest;
      return manifest;
    } finally {
      if (ownsClient) {
        client.close();
      }
    }
  }

  /// Resolves a logo [Uri] synchronously using the cached manifest, returning `null` if missing.
  Uri? resolveLogoUriSync(
    LogoCategory category,
    String tag, {
    LogoFormatPreference preference = LogoFormatPreference.preferSvg,
  }) {
    final TaxonomyLogoManifest? manifest = _cachedManifest;
    if (manifest == null) {
      return null;
    }
    final String slug = normalizeTag(tag);
    final String? relPath = manifest.lookupRelativePath(
      category,
      slug,
      preference: preference,
    );
    if (relPath == null || relPath.isEmpty) {
      return null;
    }
    final List<String> segments = relPath
        .split('/')
        .where((String s) => s.isNotEmpty)
        .toList();
    return baseUri.resolveUri(Uri(pathSegments: segments));
  }

  /// Loads the manifest (if not cached) and resolves the logo [Uri] for [category] and [tag].
  Future<Uri?> getLogoUri(
    LogoCategory category,
    String tag, {
    LogoFormatPreference preference = LogoFormatPreference.preferSvg,
    bool forceRefresh = false,
  }) async {
    await loadManifest(forceRefresh: forceRefresh);
    return resolveLogoUriSync(category, tag, preference: preference);
  }

  /// Convenience helper returning the resolved URL string or `null`.
  Future<String?> getLogoUrl(
    LogoCategory category,
    String tag, {
    LogoFormatPreference preference = LogoFormatPreference.preferSvg,
    bool forceRefresh = false,
  }) async {
    final Uri? uri = await getLogoUri(
      category,
      tag,
      preference: preference,
      forceRefresh: forceRefresh,
    );
    return uri?.toString();
  }

  static Uri _ensureTrailingSlash(Uri uri) {
    if (uri.path.endsWith('/')) {
      return uri;
    }
    return uri.replace(path: '${uri.path}/');
  }
}

/// Brand-specific facade around [TaxonomyLogoHelper].
class BrandImageHelper {
  /// Creates a brand logo resolver using [helper] or default settings.
  BrandImageHelper({
    TaxonomyLogoHelper? helper,
    Uri? baseUri,
    Uri? manifestUri,
    http.Client? httpClient,
    TaxonomyLogoManifest? initialManifest,
  }) : _helper =
           helper ??
           TaxonomyLogoHelper(
             baseUri: baseUri,
             manifestUri: manifestUri,
             httpClient: httpClient,
             initialManifest: initialManifest,
           );

  final TaxonomyLogoHelper _helper;

  /// Resolves the logo [Uri] for [brandTag] or returns `null` if none exists.
  Future<Uri?> getBrandLogoUri(
    String brandTag, {
    LogoFormatPreference preference = LogoFormatPreference.preferSvg,
    bool forceRefresh = false,
  }) => _helper.getLogoUri(
    LogoCategory.brands,
    brandTag,
    preference: preference,
    forceRefresh: forceRefresh,
  );

  /// Synchronously resolves [brandTag] from an already-loaded manifest.
  Uri? resolveBrandLogoUriSync(
    String brandTag, {
    LogoFormatPreference preference = LogoFormatPreference.preferSvg,
  }) => _helper.resolveLogoUriSync(
    LogoCategory.brands,
    brandTag,
    preference: preference,
  );
}

/// Store-specific facade around [TaxonomyLogoHelper].
class StoreImageHelper {
  /// Creates a store logo resolver using [helper] or default settings.
  StoreImageHelper({
    TaxonomyLogoHelper? helper,
    Uri? baseUri,
    Uri? manifestUri,
    http.Client? httpClient,
    TaxonomyLogoManifest? initialManifest,
  }) : _helper =
           helper ??
           TaxonomyLogoHelper(
             baseUri: baseUri,
             manifestUri: manifestUri,
             httpClient: httpClient,
             initialManifest: initialManifest,
           );

  final TaxonomyLogoHelper _helper;

  /// Resolves the logo [Uri] for [storeTag] or returns `null` if none exists.
  Future<Uri?> getStoreLogoUri(
    String storeTag, {
    LogoFormatPreference preference = LogoFormatPreference.preferSvg,
    bool forceRefresh = false,
  }) => _helper.getLogoUri(
    LogoCategory.stores,
    storeTag,
    preference: preference,
    forceRefresh: forceRefresh,
  );

  /// Synchronously resolves [storeTag] from an already-loaded manifest.
  Uri? resolveStoreLogoUriSync(
    String storeTag, {
    LogoFormatPreference preference = LogoFormatPreference.preferSvg,
  }) => _helper.resolveLogoUriSync(
    LogoCategory.stores,
    storeTag,
    preference: preference,
  );
}
