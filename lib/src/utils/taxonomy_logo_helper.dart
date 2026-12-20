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
  int _loadGeneration = 0;

  static final RegExp _langPrefixRegex = RegExp(r'^[a-z]{2,3}:');
  static final RegExp _apostropheRegex = RegExp(r"['’`]");
  static final RegExp _nonAlnumRegex = RegExp(r'[^a-z0-9]+');
  static final RegExp _trimHyphensRegex = RegExp(r'^-+|-+$');

  static const Map<String, String> _nfkdGroups = <String, String>{
    '0': '⁰₀',
    '03': '↉',
    '1': '¹₁⅟',
    '110': '⅒',
    '12': '½',
    '13': '⅓',
    '14': '¼',
    '15': '⅕',
    '16': '⅙',
    '17': '⅐',
    '18': '⅛',
    '19': '⅑',
    '2': '²₂',
    '23': '⅔',
    '25': '⅖',
    '3': '³₃',
    '34': '¾',
    '35': '⅗',
    '38': '⅜',
    '4': '⁴₄',
    '45': '⅘',
    '5': '⁵₅',
    '56': '⅚',
    '58': '⅝',
    '6': '⁶₆',
    '7': '⁷₇',
    '78': '⅞',
    '8': '⁸₈',
    '9': '⁹₉',
    'a': 'ªÀÁÂÃÄÅàáâãäåĀāĂăĄąǍǎǞǟǠǡǺǻȀȁȂȃȦȧᴬᵃḀḁẚẠạẢảẤấẦầẨẩẪẫẬậẮắẰằẲẳẴẵẶặₐÅ',
    'a/c': '℀',
    'a/s': '℁',
    'b': 'ᴮᵇḂḃḄḅḆḇℬ',
    'c': 'ÇçĆćĈĉĊċČčᶜḈḉℂ℃ℭⅭⅽ',
    'c/o': '℅',
    'c/u': '℆',
    'd': 'ĎďᴰᵈḊḋḌḍḎḏḐḑḒḓⅅⅆⅮⅾ',
    'dz': 'ǄǅǆǱǲǳ',
    'e': 'ÈÉÊËèéêëĒēĔĕĖėĘęĚěȄȅȆȇȨȩᴱᵉḔḕḖḗḘḙḚḛḜḝẸẹẺẻẼẽẾếỀềỂểỄễỆệₑℯℰⅇ',
    'f': 'ᶠḞḟ℉ℱ',
    'fax': '℻',
    'ff': 'ﬀ',
    'ffi': 'ﬃ',
    'ffl': 'ﬄ',
    'fi': 'ﬁ',
    'fl': 'ﬂ',
    'g': 'ĜĝĞğĠġĢģǦǧǴǵᴳᵍḠḡℊ',
    'h': 'ĤĥȞȟʰᴴḢḣḤḥḦḧḨḩḪḫẖₕℋℌℍℎ',
    'i': 'ÌÍÎÏìíîïĨĩĪīĬĭĮįİǏǐȈȉȊȋᴵᵢḬḭḮḯỈỉỊịⁱℐℑℹⅈⅠⅰ',
    'ii': 'Ⅱⅱ',
    'iii': 'Ⅲⅲ',
    'ij': 'Ĳĳ',
    'iv': 'Ⅳⅳ',
    'ix': 'Ⅸⅸ',
    'j': 'Ĵĵǰʲᴶⅉⱼ',
    'k': 'ĶķǨǩᴷᵏḰḱḲḳḴḵₖK',
    'l': 'ĹĺĻļĽľĿŀˡᴸḶḷḸḹḺḻḼḽₗℒℓⅬⅼ',
    'lj': 'Ǉǈǉ',
    'm': 'ᴹᵐḾḿṀṁṂṃₘℳⅯⅿ',
    'n': 'ÑñŃńŅņŇňŉǸǹᴺṄṅṆṇṈṉṊṋⁿₙℕ',
    'nj': 'Ǌǋǌ',
    'no': '№',
    'o': 'ºÒÓÔÕÖòóôõöŌōŎŏŐőƠơǑǒǪǫǬǭȌȍȎȏȪȫȬȭȮȯȰȱᴼᵒṌṍṎṏṐṑṒṓỌọỎỏỐốỒồỔổỖỗỘộỚớỜờỞởỠỡỢợₒℴ',
    'p': 'ᴾᵖṔṕṖṗₚℙ',
    'q': 'ℚ',
    'r': 'ŔŕŖŗŘřȐȑȒȓʳᴿᵣṘṙṚṛṜṝṞṟℛℜℝ',
    'rs': '₨',
    's': 'ŚśŜŝŞşŠšſȘșˢṠṡṢṣṤṥṦṧṨṩẛₛ',
    'sm': '℠',
    'st': 'ﬅﬆ',
    't': 'ŢţŤťȚțᵀᵗṪṫṬṭṮṯṰṱẗₜ',
    'tel': '℡',
    'tm': '™',
    'u': 'ÙÚÛÜùúûüŨũŪūŬŭŮůŰűŲųƯưǓǔǕǖǗǘǙǚǛǜȔȕȖȗᵁᵘᵤṲṳṴṵṶṷṸṹṺṻỤụỦủỨứỪừỬửỮữỰự',
    'v': 'ᵛᵥṼṽṾṿⅤⅴⱽ',
    'vi': 'Ⅵⅵ',
    'vii': 'Ⅶⅶ',
    'viii': 'Ⅷⅷ',
    'w': 'ŴŵʷᵂẀẁẂẃẄẅẆẇẈẉẘ',
    'x': 'ˣẊẋẌẍₓⅩⅹ',
    'xi': 'Ⅺⅺ',
    'xii': 'Ⅻⅻ',
    'y': 'ÝýÿŶŷŸȲȳʸẎẏẙỲỳỴỵỶỷỸỹ',
    'z': 'ŹźŻżŽžᶻẐẑẒẓẔẕℤℨ',
  };

  static final Map<int, String> _nfkdAsciiMap = _buildNfkdAsciiMap();

  static Map<int, String> _buildNfkdAsciiMap() {
    final Map<int, String> map = <int, String>{};
    _nfkdGroups.forEach((String ascii, String chars) {
      for (final int rune in chars.runes) {
        map[rune] = ascii;
      }
    });
    return map;
  }

  static String _toNfkdAscii(String input) {
    final StringBuffer asciiBuffer = StringBuffer();
    for (final int rune in input.runes) {
      if (rune <= 0x7F) {
        asciiBuffer.writeCharCode(rune);
      } else if (rune >= 0xFF01 && rune <= 0xFF5E) {
        asciiBuffer.writeCharCode(rune - 0xFEE0);
      } else if (rune == 0x00A0 ||
          (rune >= 0x2000 && rune <= 0x200A) ||
          rune == 0x202F ||
          rune == 0x205F ||
          rune == 0x3000) {
        asciiBuffer.write(' ');
      } else {
        final String? mapped = _nfkdAsciiMap[rune];
        if (mapped != null) {
          asciiBuffer.write(mapped);
        }
      }
    }
    return asciiBuffer.toString();
  }

  /// Returns `true` if a manifest has already been loaded and cached.
  bool get hasCachedManifest => _cachedManifest != null;

  /// Clears any cached [TaxonomyLogoManifest].
  void clearCache() {
    _cachedManifest = null;
    _loadGeneration++;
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
    // Emulates `unicodedata.normalize("NFKD", ...).encode("ascii", "ignore")`,
    // dropping combining diacritical marks and unmapped non-ASCII runes.
    final String asciiLower = _toNfkdAscii(withoutLang).toLowerCase();
    final String noApostrophes = asciiLower.replaceAll(_apostropheRegex, '');
    return noApostrophes
        .replaceAll(_nonAlnumRegex, '-')
        .replaceAll(_trimHyphensRegex, '');
  }

  /// Loads and caches the manifest from `baseUri/manifestPath`.
  Future<TaxonomyLogoManifest> loadManifest({bool forceRefresh = false}) async {
    if (!forceRefresh && _cachedManifest != null) {
      return _cachedManifest!;
    }
    final int generation = ++_loadGeneration;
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
      if (generation == _loadGeneration) {
        _cachedManifest = manifest;
      }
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
    return _resolveFromManifest(manifest, category, tag, preference);
  }

  /// Loads the manifest (if not cached) and resolves the logo [Uri] for [category] and [tag].
  Future<Uri?> getLogoUri(
    LogoCategory category,
    String tag, {
    LogoFormatPreference preference = LogoFormatPreference.preferSvg,
    bool forceRefresh = false,
  }) async {
    final TaxonomyLogoManifest manifest = await loadManifest(
      forceRefresh: forceRefresh,
    );
    return _resolveFromManifest(manifest, category, tag, preference);
  }

  Uri? _resolveFromManifest(
    TaxonomyLogoManifest manifest,
    LogoCategory category,
    String tag,
    LogoFormatPreference preference,
  ) {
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
