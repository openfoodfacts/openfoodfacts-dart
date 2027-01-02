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
    Map<String, String> readCategoryMap(
      Map<Object?, Object?> container,
      String key,
      String fieldName,
    ) {
      if (!container.containsKey(key)) {
        return const <String, String>{};
      }
      final Object? raw = container[key];
      if (raw is! Map) {
        throw FormatException(
          'Logo manifest "$fieldName" field must be an object',
        );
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
    if (json.containsKey('raster') && rawRaster is! Map) {
      throw const FormatException(
        'Logo manifest "raster" field must be an object',
      );
    }
    final Map<Object?, Object?> rasterMap = rawRaster is Map
        ? rawRaster
        : const <Object?, Object?>{};

    final Map<String, String> brandsRaster = json.containsKey('brands_raster')
        ? readCategoryMap(json, 'brands_raster', 'brands_raster')
        : readCategoryMap(rasterMap, 'brands', 'raster.brands');
    final Map<String, String> storesRaster = json.containsKey('stores_raster')
        ? readCategoryMap(json, 'stores_raster', 'stores_raster')
        : readCategoryMap(rasterMap, 'stores', 'raster.stores');

    return TaxonomyLogoManifest(
      version: json['version'] is int ? json['version'] as int : 1,
      brands: readCategoryMap(json, 'brands', 'brands'),
      stores: readCategoryMap(json, 'stores', 'stores'),
      brandsRaster: brandsRaster,
      storesRaster: storesRaster,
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
  Future<TaxonomyLogoManifest>? _inFlightLoad;
  int _loadGeneration = 0;

  static final RegExp _langPrefixRegex = RegExp(r'^[a-z]{2,3}:');
  static final RegExp _apostropheRegex = RegExp(r"['’`]");
  static final RegExp _nonAlnumRegex = RegExp(r'[^a-z0-9]+');
  static final RegExp _trimHyphensRegex = RegExp(r'^-+|-+$');

  static const Map<String, String> _nfkdGroups = <String, String>{
    ' ': '¨¯´¸˘˙˚˛˜˝ͺ΄΅᾽᾿῀῁῍῎῏῝῞῟῭΅´῾‗‾゛゜ﱞﱟﱠﱡﱢﱣﷻ﹉﹊﹋﹌ﹰﹲﹴﹶﹸﹺﹼﹾ￣',
    '   ': 'ﷺ',
    '!': '︕﹗',
    '!!': '‼',
    '!?': '⁉',
    '#': '﹟',
    '\$': '﹩',
    '%': '﹪',
    '&': '﹠',
    '(': '⁽₍︵﹙',
    '()': '㈀㈁㈂㈃㈄㈅㈆㈇㈈㈉㈊㈋㈌㈍㈎㈏㈐㈑㈒㈓㈔㈕㈖㈗㈘㈙㈚㈛㈜㈝㈞㈠㈡㈢㈣㈤㈥㈦㈧㈨㈩㈪㈫㈬㈭㈮㈯㈰㈱㈲㈳㈴㈵㈶㈷㈸㈹㈺㈻㈼㈽㈾㈿㉀㉁㉂㉃',
    '(1)': '⑴',
    '(10)': '⑽',
    '(11)': '⑾',
    '(12)': '⑿',
    '(13)': '⒀',
    '(14)': '⒁',
    '(15)': '⒂',
    '(16)': '⒃',
    '(17)': '⒄',
    '(18)': '⒅',
    '(19)': '⒆',
    '(2)': '⑵',
    '(20)': '⒇',
    '(3)': '⑶',
    '(4)': '⑷',
    '(5)': '⑸',
    '(6)': '⑹',
    '(7)': '⑺',
    '(8)': '⑻',
    '(9)': '⑼',
    '(a)': '⒜🄐',
    '(b)': '⒝🄑',
    '(c)': '⒞🄒',
    '(d)': '⒟🄓',
    '(e)': '⒠🄔',
    '(f)': '⒡🄕',
    '(g)': '⒢🄖',
    '(h)': '⒣🄗',
    '(i)': '⒤🄘',
    '(j)': '⒥🄙',
    '(k)': '⒦🄚',
    '(l)': '⒧🄛',
    '(m)': '⒨🄜',
    '(n)': '⒩🄝',
    '(o)': '⒪🄞',
    '(p)': '⒫🄟',
    '(q)': '⒬🄠',
    '(r)': '⒭🄡',
    '(s)': '⒮🄢',
    '(t)': '⒯🄣',
    '(u)': '⒰🄤',
    '(v)': '⒱🄥',
    '(w)': '⒲🄦',
    '(x)': '⒳🄧',
    '(y)': '⒴🄨',
    '(z)': '⒵🄩',
    ')': '⁾₎︶﹚',
    '*': '﹡',
    '+': '⁺₊﬩﹢',
    ',': '︐﹐',
    '-': '﹣',
    '.': '․﹒',
    '..': '‥︰',
    '...': '…︙',
    '0': '⁰₀⓪㍘𝟎𝟘𝟢𝟬𝟶🯰',
    '0,': '🄁',
    '0.': '🄀',
    '03': '↉',
    '1': '¹₁⅟①㋀㍙㏠𝟏𝟙𝟣𝟭𝟷🯱',
    '1,': '🄂',
    '1.': '⒈',
    '10': '⑩㋉㍢㏩',
    '10.': '⒑',
    '11': '⑪㋊㍣㏪',
    '11.': '⒒',
    '110': '⅒',
    '12': '½⑫㋋㍤㏫',
    '12.': '⒓',
    '13': '⅓⑬㍥㏬',
    '13.': '⒔',
    '14': '¼⑭㍦㏭',
    '14.': '⒕',
    '15': '⅕⑮㍧㏮',
    '15.': '⒖',
    '16': '⅙⑯㍨㏯',
    '16.': '⒗',
    '17': '⅐⑰㍩㏰',
    '17.': '⒘',
    '18': '⅛⑱㍪㏱',
    '18.': '⒙',
    '19': '⅑⑲㍫㏲',
    '19.': '⒚',
    '2': '²₂②㋁㍚㏡𝟐𝟚𝟤𝟮𝟸🯲',
    '2,': '🄃',
    '2.': '⒉',
    '20': '⑳㍬㏳',
    '20.': '⒛',
    '21': '㉑㍭㏴',
    '22': '㉒㍮㏵',
    '23': '⅔㉓㍯㏶',
    '24': '㉔㍰㏷',
    '25': '⅖㉕㏸',
    '26': '㉖㏹',
    '27': '㉗㏺',
    '28': '㉘㏻',
    '29': '㉙㏼',
    '3': '³₃③㋂㍛㏢𝟑𝟛𝟥𝟯𝟹🯳',
    '3,': '🄄',
    '3.': '⒊',
    '30': '㉚㏽',
    '31': '㉛㏾',
    '32': '㉜',
    '33': '㉝',
    '34': '¾㉞',
    '35': '⅗㉟',
    '36': '㊱',
    '37': '㊲',
    '38': '⅜㊳',
    '39': '㊴',
    '4': '⁴₄④㋃㍜㏣𝟒𝟜𝟦𝟰𝟺🯴',
    '4,': '🄅',
    '4.': '⒋',
    '40': '㊵',
    '41': '㊶',
    '42': '㊷',
    '43': '㊸',
    '44': '㊹',
    '45': '⅘㊺',
    '46': '㊻',
    '47': '㊼',
    '48': '㊽',
    '49': '㊾',
    '5': '⁵₅⑤㋄㍝㏤𝟓𝟝𝟧𝟱𝟻🯵',
    '5,': '🄆',
    '5.': '⒌',
    '50': '㊿',
    '56': '⅚',
    '58': '⅝',
    '6': '⁶₆⑥㋅㍞㏥𝟔𝟞𝟨𝟲𝟼🯶',
    '6,': '🄇',
    '6.': '⒍',
    '7': '⁷₇⑦㋆㍟㏦𝟕𝟟𝟩𝟳𝟽🯷',
    '7,': '🄈',
    '7.': '⒎',
    '78': '⅞',
    '8': '⁸₈⑧㋇㍠㏧𝟖𝟠𝟪𝟴𝟾🯸',
    '8,': '🄉',
    '8.': '⒏',
    '9': '⁹₉⑨㋈㍡㏨𝟗𝟡𝟫𝟵𝟿🯹',
    '9,': '🄊',
    '9.': '⒐',
    ':': '︓﹕',
    '::=': '⩴',
    ';': ';︔﹔',
    '<': '≮﹤',
    '=': '⁼₌≠﹦',
    '==': '⩵',
    '===': '⩶',
    '>': '≯﹥',
    '?': '︖﹖',
    '?!': '⁈',
    '??': '⁇',
    '@': '﹫',
    '[': '﹇',
    '\\': '﹨',
    ']': '﹈',
    '_': '︳︴﹍﹎﹏',
    '`': '`',
    'a': 'ªÀÁÂÃÄÅàáâãäåĀāĂăĄąǍǎǞǟǠǡǺǻȀȁȂȃȦȧᴬᵃḀḁẚẠạẢảẤấẦầẨẩẪẫẬậẮắẰằẲẳẴẵẶặₐÅⒶⓐ㎂𝐀𝐚𝐴𝑎𝑨𝒂𝒜𝒶𝓐𝓪𝔄𝔞𝔸𝕒𝕬𝖆𝖠𝖺𝗔𝗮𝘈𝘢𝘼𝙖𝙰𝚊🄰',
    'a.m.': '㏂',
    'a/c': '℀',
    'a/s': '℁',
    'am': '㏟',
    'au': '㍳',
    'b': 'ᴮᵇḂḃḄḅḆḇℬⒷⓑ𝐁𝐛𝐵𝑏𝑩𝒃𝒷𝓑𝓫𝔅𝔟𝔹𝕓𝕭𝖇𝖡𝖻𝗕𝗯𝘉𝘣𝘽𝙗𝙱𝚋🄱',
    'bar': '㍴',
    'bq': '㏃',
    'c': 'ÇçĆćĈĉĊċČčᶜḈḉℂ℃ℭⅭⅽⒸⓒꟲ𝐂𝐜𝐶𝑐𝑪𝒄𝒞𝒸𝓒𝓬𝔠𝕔𝕮𝖈𝖢𝖼𝗖𝗰𝘊𝘤𝘾𝙘𝙲𝚌🄫🄲',
    'c/o': '℅',
    'c/u': '℆',
    'cal': '㎈',
    'cc': '㏄',
    'cd': '㏅🄭',
    'ckg': '㏆',
    'cm': '㎝',
    'cm2': '㎠',
    'cm3': '㎤',
    'co.': '㏇',
    'd': 'ĎďᴰᵈḊḋḌḍḎḏḐḑḒḓⅅⅆⅮⅾⒹⓓ𝐃𝐝𝐷𝑑𝑫𝒅𝒟𝒹𝓓𝓭𝔇𝔡𝔻𝕕𝕯𝖉𝖣𝖽𝗗𝗱𝘋𝘥𝘿𝙙𝙳𝚍🄳',
    'da': '㍲',
    'db': '㏈',
    'dj': '🆐',
    'dl': '㎗',
    'dm': '㍷',
    'dm2': '㍸',
    'dm3': '㍹',
    'dz': 'ǄǅǆǱǲǳ',
    'e': 'ÈÉÊËèéêëĒēĔĕĖėĘęĚěȄȅȆȇȨȩᴱᵉḔḕḖḗḘḙḚḛḜḝẸẹẺẻẼẽẾếỀềỂểỄễỆệₑℯℰⅇⒺⓔ𝐄𝐞𝐸𝑒𝑬𝒆𝓔𝓮𝔈𝔢𝔼𝕖𝕰𝖊𝖤𝖾𝗘𝗲𝘌𝘦𝙀𝙚𝙴𝚎🄴',
    'erg': '㋍',
    'ev': '㋎',
    'f': 'ᶠḞḟ℉ℱⒻⓕ㎌ꟳ𝐅𝐟𝐹𝑓𝑭𝒇𝒻𝓕𝓯𝔉𝔣𝔽𝕗𝕱𝖋𝖥𝖿𝗙𝗳𝘍𝘧𝙁𝙛𝙵𝚏🄵',
    'fax': '℻',
    'ff': 'ﬀ',
    'ffi': 'ﬃ',
    'ffl': 'ﬄ',
    'fi': 'ﬁ',
    'fl': 'ﬂ',
    'fm': '㎙',
    'g': 'ĜĝĞğĠġĢģǦǧǴǵᴳᵍḠḡℊⒼⓖ㎍𝐆𝐠𝐺𝑔𝑮𝒈𝒢𝓖𝓰𝔊𝔤𝔾𝕘𝕲𝖌𝖦𝗀𝗚𝗴𝘎𝘨𝙂𝙜𝙶𝚐🄶',
    'gal': '㏿',
    'gb': '㎇',
    'ghz': '㎓',
    'gpa': '㎬',
    'gy': '㏉',
    'h': 'ĤĥȞȟʰᴴḢḣḤḥḦḧḨḩḪḫẖₕℋℌℍℎⒽⓗ𝐇𝐡𝐻𝑯𝒉𝒽𝓗𝓱𝔥𝕙𝕳𝖍𝖧𝗁𝗛𝗵𝘏𝘩𝙃𝙝𝙷𝚑🄷',
    'ha': '㏊',
    'hg': '㋌',
    'hp': '㏋',
    'hpa': '㍱',
    'hv': '🅊',
    'hz': '㎐',
    'i': 'ÌÍÎÏìíîïĨĩĪīĬĭĮįİǏǐȈȉȊȋᴵᵢḬḭḮḯỈỉỊịⁱℐℑℹⅈⅠⅰⒾⓘ𝐈𝐢𝐼𝑖𝑰𝒊𝒾𝓘𝓲𝔦𝕀𝕚𝕴𝖎𝖨𝗂𝗜𝗶𝘐𝘪𝙄𝙞𝙸𝚒🄸',
    'ii': 'Ⅱⅱ',
    'iii': 'Ⅲⅲ',
    'ij': 'Ĳĳ',
    'in': '㏌',
    'iu': '㍺',
    'iv': 'Ⅳⅳ',
    'ix': 'Ⅸⅸ',
    'j': 'ĴĵǰʲᴶⅉⒿⓙⱼ𝐉𝐣𝐽𝑗𝑱𝒋𝒥𝒿𝓙𝓳𝔍𝔧𝕁𝕛𝕵𝖏𝖩𝗃𝗝𝗷𝘑𝘫𝙅𝙟𝙹𝚓🄹',
    'k': 'ĶķǨǩᴷᵏḰḱḲḳḴḵₖKⓀⓚ㏀𝐊𝐤𝐾𝑘𝑲𝒌𝒦𝓀𝓚𝓴𝔎𝔨𝕂𝕜𝕶𝖐𝖪𝗄𝗞𝗸𝘒𝘬𝙆𝙠𝙺𝚔🄺',
    'ka': '㎄',
    'kb': '㎅',
    'kcal': '㎉',
    'kg': '㎏',
    'khz': '㎑',
    'kk': '㏍',
    'kl': '㎘',
    'km': '㎞㏎',
    'km2': '㎢',
    'km3': '㎦',
    'kpa': '㎪',
    'kt': '㏏',
    'kv': '㎸',
    'kw': '㎾',
    'l': 'ĹĺĻļĽľĿŀˡᴸḶḷḸḹḺḻḼḽₗℒℓⅬⅼⓁⓛ㎕𝐋𝐥𝐿𝑙𝑳𝒍𝓁𝓛𝓵𝔏𝔩𝕃𝕝𝕷𝖑𝖫𝗅𝗟𝗹𝘓𝘭𝙇𝙡𝙻𝚕🄻',
    'lj': 'Ǉǈǉ',
    'lm': '㏐',
    'ln': '㏑',
    'log': '㏒',
    'ltd': '㋏',
    'lx': '㏓',
    'm': 'ᴹᵐḾḿṀṁṂṃₘℳⅯⅿⓂⓜ㎛㏁𝐌𝐦𝑀𝑚𝑴𝒎𝓂𝓜𝓶𝔐𝔪𝕄𝕞𝕸𝖒𝖬𝗆𝗠𝗺𝘔𝘮𝙈𝙢𝙼𝚖🄼',
    'm2': '㎡',
    'm3': '㎥',
    'ma': '㎃',
    'mb': '㎆㏔',
    'mc': '🅪',
    'md': '🅫',
    'mg': '㎎',
    'mhz': '㎒',
    'mil': '㏕',
    'ml': '㎖',
    'mm': '㎜',
    'mm2': '㎟',
    'mm3': '㎣',
    'mol': '㏖',
    'mpa': '㎫',
    'mr': '🅬',
    'ms': '㎧㎳',
    'ms2': '㎨',
    'mv': '㎷㎹🅋',
    'mw': '㎽㎿',
    'n': 'ÑñŃńŅņŇňŉǸǹᴺṄṅṆṇṈṉṊṋⁿₙℕⓃⓝ𝐍𝐧𝑁𝑛𝑵𝒏𝒩𝓃𝓝𝓷𝔑𝔫𝕟𝕹𝖓𝖭𝗇𝗡𝗻𝘕𝘯𝙉𝙣𝙽𝚗🄽',
    'na': '㎁',
    'nf': '㎋',
    'nj': 'Ǌǋǌ',
    'nm': '㎚',
    'no': '№',
    'ns': '㎱',
    'nv': '㎵',
    'nw': '㎻',
    'o': 'ºÒÓÔÕÖòóôõöŌōŎŏŐőƠơǑǒǪǫǬǭȌȍȎȏȪȫȬȭȮȯȰȱᴼᵒṌṍṎṏṐṑṒṓỌọỎỏỐốỒồỔổỖỗỘộỚớỜờỞởỠỡỢợₒℴⓄⓞ𝐎𝐨𝑂𝑜𝑶𝒐𝒪𝓞𝓸𝔒𝔬𝕆𝕠𝕺𝖔𝖮𝗈𝗢𝗼𝘖𝘰𝙊𝙤𝙾𝚘🄾',
    'ov': '㍵',
    'p': 'ᴾᵖṔṕṖṗₚℙⓅⓟ𝐏𝐩𝑃𝑝𝑷𝒑𝒫𝓅𝓟𝓹𝔓𝔭𝕡𝕻𝖕𝖯𝗉𝗣𝗽𝘗𝘱𝙋𝙥𝙿𝚙🄿',
    'p.m.': '㏘',
    'pa': '㎀㎩',
    'pc': '㍶',
    'pf': '㎊',
    'ph': '㏗',
    'ppm': '㏙',
    'ppv': '🅎',
    'pr': '㏚',
    'ps': '㎰',
    'pte': '㉐',
    'pv': '㎴',
    'pw': '㎺',
    'q': 'ℚⓆⓠꟴ𐞥𝐐𝐪𝑄𝑞𝑸𝒒𝒬𝓆𝓠𝓺𝔔𝔮𝕢𝕼𝖖𝖰𝗊𝗤𝗾𝘘𝘲𝙌𝙦𝚀𝚚🅀',
    'r': 'ŔŕŖŗŘřȐȑȒȓʳᴿᵣṘṙṚṛṜṝṞṟℛℜℝⓇⓡ𝐑𝐫𝑅𝑟𝑹𝒓𝓇𝓡𝓻𝔯𝕣𝕽𝖗𝖱𝗋𝗥𝗿𝘙𝘳𝙍𝙧𝚁𝚛🄬🅁',
    'rad': '㎭',
    'rads': '㎮',
    'rads2': '㎯',
    'rs': '₨',
    's': 'ŚśŜŝŞşŠšſȘșˢṠṡṢṣṤṥṦṧṨṩẛₛⓈⓢ㎲𝐒𝐬𝑆𝑠𝑺𝒔𝒮𝓈𝓢𝓼𝔖𝔰𝕊𝕤𝕾𝖘𝖲𝗌𝗦𝘀𝘚𝘴𝙎𝙨𝚂𝚜🄪🅂',
    'sd': '🅌',
    'sm': '℠',
    'sr': '㏛',
    'ss': '🅍',
    'st': 'ﬅﬆ',
    'sv': '㏜',
    't': 'ŢţŤťȚțᵀᵗṪṫṬṭṮṯṰṱẗₜⓉⓣ𝐓𝐭𝑇𝑡𝑻𝒕𝒯𝓉𝓣𝓽𝔗𝔱𝕋𝕥𝕿𝖙𝖳𝗍𝗧𝘁𝘛𝘵𝙏𝙩𝚃𝚝🅃',
    'tel': '℡',
    'thz': '㎔',
    'tm': '™',
    'u': 'ÙÚÛÜùúûüŨũŪūŬŭŮůŰűŲųƯưǓǔǕǖǗǘǙǚǛǜȔȕȖȗᵁᵘᵤṲṳṴṵṶṷṸṹṺṻỤụỦủỨứỪừỬửỮữỰựⓊⓤ𝐔𝐮𝑈𝑢𝑼𝒖𝒰𝓊𝓤𝓾𝔘𝔲𝕌𝕦𝖀𝖚𝖴𝗎𝗨𝘂𝘜𝘶𝙐𝙪𝚄𝚞🅄',
    'v': 'ᵛᵥṼṽṾṿⅤⅴⓋⓥⱽ㎶𝐕𝐯𝑉𝑣𝑽𝒗𝒱𝓋𝓥𝓿𝔙𝔳𝕍𝕧𝖁𝖛𝖵𝗏𝗩𝘃𝘝𝘷𝙑𝙫𝚅𝚟🅅',
    'vi': 'Ⅵⅵ',
    'vii': 'Ⅶⅶ',
    'viii': 'Ⅷⅷ',
    'vm': '㏞',
    'w': 'ŴŵʷᵂẀẁẂẃẄẅẆẇẈẉẘⓌⓦ㎼𝐖𝐰𝑊𝑤𝑾𝒘𝒲𝓌𝓦𝔀𝔚𝔴𝕎𝕨𝖂𝖜𝖶𝗐𝗪𝘄𝘞𝘸𝙒𝙬𝚆𝚠🅆',
    'wb': '㏝',
    'wc': '🅏',
    'wz': '🄮',
    'x': 'ˣẊẋẌẍₓⅩⅹⓍⓧ𝐗𝐱𝑋𝑥𝑿𝒙𝒳𝓍𝓧𝔁𝔛𝔵𝕏𝕩𝖃𝖝𝖷𝗑𝗫𝘅𝘟𝘹𝙓𝙭𝚇𝚡🅇',
    'xi': 'Ⅺⅺ',
    'xii': 'Ⅻⅻ',
    'y': 'ÝýÿŶŷŸȲȳʸẎẏẙỲỳỴỵỶỷỸỹⓎⓨ𝐘𝐲𝑌𝑦𝒀𝒚𝒴𝓎𝓨𝔂𝔜𝔶𝕐𝕪𝖄𝖞𝖸𝗒𝗬𝘆𝘠𝘺𝙔𝙮𝚈𝚢🅈',
    'z': 'ŹźŻżŽžᶻẐẑẒẓẔẕℤℨⓏⓩ𝐙𝐳𝑍𝑧𝒁𝒛𝒵𝓏𝓩𝔃𝔷𝕫𝖅𝖟𝖹𝗓𝗭𝘇𝘡𝘻𝙕𝙯𝚉𝚣🅉',
    '{': '︷﹛',
    '}': '︸﹜',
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
    _inFlightLoad = null;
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
  Future<TaxonomyLogoManifest> loadManifest({bool forceRefresh = false}) {
    if (!forceRefresh) {
      if (_cachedManifest != null) {
        return Future<TaxonomyLogoManifest>.value(_cachedManifest!);
      }
      if (_inFlightLoad != null) {
        return _inFlightLoad!;
      }
    }
    final int generation = ++_loadGeneration;
    final Future<TaxonomyLogoManifest> future = _fetchAndCacheManifest(
      generation,
    );
    _inFlightLoad = future;
    return future;
  }

  Future<TaxonomyLogoManifest> _fetchAndCacheManifest(int generation) async {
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
      final Object? decoded = jsonDecode(utf8.decode(response.bodyBytes));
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
      if (generation == _loadGeneration) {
        _inFlightLoad = null;
      }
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
    if (relPath == null || relPath.isEmpty || relPath.contains('\\')) {
      return null;
    }
    final List<String> segments = relPath
        .split('/')
        .where((String s) => s.isNotEmpty)
        .toList();
    if (segments.isEmpty || segments.any((String s) => s == '.' || s == '..')) {
      return null;
    }
    final Uri resolved = baseUri.resolveUri(Uri(pathSegments: segments));
    if (resolved.scheme != baseUri.scheme ||
        resolved.host != baseUri.host ||
        resolved.port != baseUri.port ||
        !resolved.path.startsWith(baseUri.path)) {
      return null;
    }
    return resolved;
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
