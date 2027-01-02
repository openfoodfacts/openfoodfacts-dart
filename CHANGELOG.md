# Changelog

## [3.33.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.32.0...v3.33.0) (2027-01-02)


### Features

* add price-tags and receipt-items GET methods to OpenPricesAPIClient ([#1306](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1306)) ([5bf297a](https://github.com/openfoodfacts/openfoodfacts-dart/commit/5bf297a0fec908c462eeb88b62bbf83e25aaf340))
* detect invalid barcode status and guard saveProduct against blank barcodes ([#1335](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1335)) ([62c7f4d](https://github.com/openfoodfacts/openfoodfacts-dart/commit/62c7f4db326b9dea8e30673bac47dfd33024a559))


### Bug Fixes

* add action pinning per github ([#1314](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1314)) ([f8f4378](https://github.com/openfoodfacts/openfoodfacts-dart/commit/f8f43789564ce413e5d267dbe3bfd96819ae2744))
* barcode validator accepted non-digit characters ([#1310](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1310)) ([831bda2](https://github.com/openfoodfacts/openfoodfacts-dart/commit/831bda2d3ba7b1fba79c56a1681879e1d0a11d83))
* latest country/currency updates ([#1312](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1312)) ([04c4e9f](https://github.com/openfoodfacts/openfoodfacts-dart/commit/04c4e9f5825000a33a9538a7f1ea1b2f9612867d))
* prices with price_per LITER failed to decode ([#1334](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1334)) ([cf5efa8](https://github.com/openfoodfacts/openfoodfacts-dart/commit/cf5efa8b26f2818f6c6b9368d7adfef888657b15))
* schemaVersion returned null for API 3.5 ([#1313](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1313)) ([bdd35bc](https://github.com/openfoodfacts/openfoodfacts-dart/commit/bdd35bce89790a98919790019ea2af34f9764dd9))

## [3.32.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.31.1...v3.32.0) (2026-11-05)


### Features

* no nutrition data on packaging flag (API 3.5) ([#1301](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1301)) ([64237b8](https://github.com/openfoodfacts/openfoodfacts-dart/commit/64237b8c7c69dabb17fc1c894ab11dedec5bd1c4))

## [3.31.1](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.31.0...v3.31.1) (2026-10-19)


### Bug Fixes

* new nutrition fine-tuning ([#1291](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1291)) ([fe69fbc](https://github.com/openfoodfacts/openfoodfacts-dart/commit/fe69fbca7d836a28c562c2550f8d0950440b73d3))

## [3.31.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.30.2...v3.31.0) (2026-10-07)


### Features

* [#1158](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1158) - Add quantityString and safely type productQuantity to num ([#1212](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1212)) ([b560bee](https://github.com/openfoodfacts/openfoodfacts-dart/commit/b560beece983d5f2aa7fbc4f16ff9c338e5bbafa))
* 1216 - added iso3code, nativeName and englishName to languages ([#1218](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1218)) ([ca4bd2f](https://github.com/openfoodfacts/openfoodfacts-dart/commit/ca4bd2fb16936f23a432105dcc6cf103b13c9236))
* 1238 - support of API 3.1 ([#1243](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1243)) ([86ba988](https://github.com/openfoodfacts/openfoodfacts-dart/commit/86ba988388888b7defe54dae43ce9d0b7a4d16a7))
* 1244 - support of API 3.2 ([#1247](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1247)) ([04e4b97](https://github.com/openfoodfacts/openfoodfacts-dart/commit/04e4b97003921daa4637b118733562723b30da57))
* 1250 - API 3.3 support ([#1251](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1251)) ([52d4912](https://github.com/openfoodfacts/openfoodfacts-dart/commit/52d491234be8531743738f680144c1ba48c07e36))
* 1252 - API 3.4 support ([#1253](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1253)) ([04317fb](https://github.com/openfoodfacts/openfoodfacts-dart/commit/04317fb1c357240629be157ae92fbf5c46e99e1a))
* 1254 - support API 3.5 and its new nutrition methods ([#1257](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1257)) ([a842316](https://github.com/openfoodfacts/openfoodfacts-dart/commit/a8423168dc3719662c9c8d396c05c79dabf6b6b9))
* 1256 - new fields novaGroupError and novaGroupsMarkers ([#1282](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1282)) ([7e257d5](https://github.com/openfoodfacts/openfoodfacts-dart/commit/7e257d591fa0688421ad7e0cd355505acef4c193))
* 871 - support nutrient units and modifiers ([#1178](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1178)) ([805a9a8](https://github.com/openfoodfacts/openfoodfacts-dart/commit/805a9a8375e7480367ad5a027035bde6d8f35e84))
* add TSV parser for offline database export ([#1215](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1215)) ([d622db0](https://github.com/openfoodfacts/openfoodfacts-dart/commit/d622db00c62aaab0514212fe28c71bfa91c9746c))
* upgrade for create and upgrade price objects and methods ([#1189](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1189)) ([03943ec](https://github.com/openfoodfacts/openfoodfacts-dart/commit/03943ec17e43d3f333fdbf59ea6bce4120520efd))


### Bug Fixes

* 1109 - unit test on TEST env, not PROD anymore ([#1220](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1220)) ([0e3c440](https://github.com/openfoodfacts/openfoodfacts-dart/commit/0e3c4409c72f481e04d8d1d8f628a5ffa0a6c0e0))
* 1217 - clean error when incorrect credentials ([#1219](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1219)) ([6c32341](https://github.com/openfoodfacts/openfoodfacts-dart/commit/6c323416ec94f84eb6785bee59790aefd16098c7))
* 1239 - throws on attemps to set/crop image as OTHER ([#1240](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1240)) ([5ab416f](https://github.com/openfoodfacts/openfoodfacts-dart/commit/5ab416f181b444d20e0631c4961a5f60a8573f97))
* clean extraction of some language fields ([#1231](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1231)) ([7a38e34](https://github.com/openfoodfacts/openfoodfacts-dart/commit/7a38e34d50d8594f09ffb61aee63a0a4c94090a7))
* error handling of API calls ([#1233](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1233)) ([1f320c8](https://github.com/openfoodfacts/openfoodfacts-dart/commit/1f320c89a460d0e135557eb2a91d853f852560ff))

## [3.30.2](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.30.1...v3.30.2) (2026-02-15)


### Bug Fixes

* downgraded to meta 1.17.0 because of flutter conflicts ([#1200](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1200)) ([163f2c1](https://github.com/openfoodfacts/openfoodfacts-dart/commit/163f2c1c2f6afc2c9516c2e1ef621a340af382b3))

## [3.30.1](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.30.0...v3.30.1) (2026-02-14)


### Bug Fixes

* back to max pub.dev score! ([#1197](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1197)) ([44f1fbd](https://github.com/openfoodfacts/openfoodfacts-dart/commit/44f1fbd5c248fb526bd753524a5ee8dbc8a8c0c2))

## [3.30.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.29.0...v3.30.0) (2026-02-12)


### Features

* 1134 - added search parameters "unwanted ingredients" and "ingredients filter" ([#1163](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1163)) ([e539b73](https://github.com/openfoodfacts/openfoodfacts-dart/commit/e539b7375988562e578275717529ea447ec09eb3))
* 1156 - external sources first implementation ([#1157](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1157)) ([4d74b5a](https://github.com/openfoodfacts/openfoodfacts-dart/commit/4d74b5ae7fb8cc6fb888c43f08bede3e980a65ea))
* 1184 - new class UserDetails ([#1186](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1186)) ([616211f](https://github.com/openfoodfacts/openfoodfacts-dart/commit/616211f3c36d875693ab9c0ca96fb5865ac89040))
* Bulgaria now in the Euro zone! ([#1183](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1183)) ([24159b7](https://github.com/openfoodfacts/openfoodfacts-dart/commit/24159b748551523aebe89ed8c81d9463e01f825e))
* M4 - Added support for multiproject for attributes ([#1185](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1185)) ([51988c2](https://github.com/openfoodfacts/openfoodfacts-dart/commit/51988c22df5de6166e4b680bdb42f5c0b29a51e3))
* Updated preferences api url to v3.4 - M4 ([#1181](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1181)) ([28aaf0f](https://github.com/openfoodfacts/openfoodfacts-dart/commit/28aaf0fdf31be62edc93634fa68b60e1ed956999))


### Bug Fixes

* currency fix decimals methods ([#1188](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1188)) ([56a3940](https://github.com/openfoodfacts/openfoodfacts-dart/commit/56a394054c6f347397ba88793311f9c68f18579a))
* now in Robotoff not fetching already answered questions ([#1190](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1190)) ([caefacf](https://github.com/openfoodfacts/openfoodfacts-dart/commit/caefacfe80b0751553771e99dbaa037f1b901275))

## [3.29.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.28.0...v3.29.0) (2025-12-27)


### Features

* added pet food nutrients ([#1162](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1162)) ([96eaec8](https://github.com/openfoodfacts/openfoodfacts-dart/commit/96eaec8b61039b7334210d8547e11ba070ddae1f))
* Simplified knowledge panels ([#1169](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1169)) ([babf0bf](https://github.com/openfoodfacts/openfoodfacts-dart/commit/babf0bfd81e4d06041bd8789e789e275ff707603))

## [3.28.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.27.0...v3.28.0) (2025-12-07)


### Features

* 1160 - automatically excluding read-only pseudo nutrients ([#1161](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1161)) ([3f04c5e](https://github.com/openfoodfacts/openfoodfacts-dart/commit/3f04c5e3e737f0d4775a987646b30c583933b8b7))
* flavor for product types ([#1153](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1153)) ([faa74ab](https://github.com/openfoodfacts/openfoodfacts-dart/commit/faa74abe7dc36e963d4b7b106150cb8b651cb5a1))

## [3.27.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.26.0...v3.27.0) (2025-10-24)


### Features

* 862 - added 50 nutrients ([#1152](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1152)) ([8fc745a](https://github.com/openfoodfacts/openfoodfacts-dart/commit/8fc745a1f779da47f5b3ca99fecffed71ec76361))
* Encode barcode in API queries to enable compatibility with GS1 Sunrise 2027 barcodes ([#1149](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1149)) ([479f57d](https://github.com/openfoodfacts/openfoodfacts-dart/commit/479f57d773ccf11933528f69dc7d5232b8488a6b))

## [3.26.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.25.1...v3.26.0) (2025-10-07)


### Features

* 1055 - API versions as decimal, Product.schemaVersion ([#1139](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1139)) ([24dd1de](https://github.com/openfoodfacts/openfoodfacts-dart/commit/24dd1de19c60fdf025ff81f4e1ae73dba4730cc4))
* 1062 - prices get challenge methods ([#1143](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1143)) ([74048f5](https://github.com/openfoodfacts/openfoodfacts-dart/commit/74048f5838149fefb3806539aa3e65ea5c7d657d))
* 1135 - getLocalizedNames, getCanonicalTags new taxonomy methods ([#1136](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1136)) ([a8c3517](https://github.com/openfoodfacts/openfoodfacts-dart/commit/a8c3517734bad17e2219d317d13b8f4451b9a9d3))
* 905 - new units "% DV" and "IU" ([#1146](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1146)) ([301eb90](https://github.com/openfoodfacts/openfoodfacts-dart/commit/301eb90e1c017aefc735fb91ab9737f442251ca0))
* **knowledge-panels:** Implement 2 new subcases for knowledge panels actions ([#1121](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1121)) ([069a075](https://github.com/openfoodfacts/openfoodfacts-dart/commit/069a075eb5e66246af189599746f21b8c8febd40))


### Bug Fixes

* 1089 - removed FROM from http header - for web only ([#1145](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1145)) ([ace8d6b](https://github.com/openfoodfacts/openfoodfacts-dart/commit/ace8d6bf325f8d8fd4b6192fcec0bc4e90a48597))

## [3.25.1](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.25.0...v3.25.1) (2025-09-08)


### Bug Fixes

* 1128 - minor changes to price tests ([#1131](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1131)) ([369d3a4](https://github.com/openfoodfacts/openfoodfacts-dart/commit/369d3a4be1d9d96d48cada9d553f126477d0e477))

## [3.25.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.24.0...v3.25.0) (2025-09-05)


### Features

* 1125 - max number of decimal numbers for each currency ([#1126](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1126)) ([3e66004](https://github.com/openfoodfacts/openfoodfacts-dart/commit/3e660040fd5adff53ba224237ebace699c1c6305))
* Add `source` to the `Proof` object ([#1091](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1091)) ([c3b1b74](https://github.com/openfoodfacts/openfoodfacts-dart/commit/c3b1b74c2b3ccd232353c7b71674a2550664b76b))

## [3.24.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.23.0...v3.24.0) (2025-06-27)


### Features

* 1104 - folksonomy "getValues" ([#1105](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1105)) ([cc4ee57](https://github.com/openfoodfacts/openfoodfacts-dart/commit/cc4ee57e7cbf6f407ce0b2ee22221ecc3acf78ef))


### Bug Fixes

* 1099 - additional test for "folksonomy get product tag": "not found" ([#1102](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1102)) ([ca2447c](https://github.com/openfoodfacts/openfoodfacts-dart/commit/ca2447cb7677b710517b54909add91808f9f2535))

## [3.23.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.22.0...v3.23.0) (2025-06-09)


### Features

* add percentage type and name field to TitleElement ([#1086](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1086)) ([11cfccf](https://github.com/openfoodfacts/openfoodfacts-dart/commit/11cfccf3ae695c07999045cc593aa57e2b4a8dd9))
* Added Get user data function OpenPricesAPIClient ([#1085](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1085)) ([f0cd3aa](https://github.com/openfoodfacts/openfoodfacts-dart/commit/f0cd3aa66dd276d51dc2de01e0c4036ce325ca19))
* bring supported wiki country page up to date ([#1049](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1049)) ([9364fdf](https://github.com/openfoodfacts/openfoodfacts-dart/commit/9364fdfc55c219f3e02857814120b7ab54248326))


### Bug Fixes

* 1038 - feedback for incorrect packaging numbers ([#1074](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1074)) ([e5f1df4](https://github.com/openfoodfacts/openfoodfacts-dart/commit/e5f1df43b09208432a7570d171f9808c18a61236))

## [3.22.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.21.0...v3.22.0) (2025-04-28)


### Features

* 1066 - new parameters for proof upload ([#1071](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1071)) ([53b2c42](https://github.com/openfoodfacts/openfoodfacts-dart/commit/53b2c4216ee52ac2464d191d288c311fe6bc8757))
* add additional parameters to PriceUser model ([#1065](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1065)) ([14174ef](https://github.com/openfoodfacts/openfoodfacts-dart/commit/14174ef6fc347266acedf3e33475ac969f772437))
* Add flexibility to PriceTotalStats ([#1059](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1059)) ([3f29110](https://github.com/openfoodfacts/openfoodfacts-dart/commit/3f291104bdc497b4db9345af2b08627996bd35d0))
* Add iso3Code field to OpenFoodFactsCountry enum per [#1067](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1067) ([#1068](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1068)) ([03c0e4e](https://github.com/openfoodfacts/openfoodfacts-dart/commit/03c0e4e3fdccc7de74dcd105d53b2706779e0874))
* Added kind parameter to getPricesParameters and getProofsParameters ([#1064](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1064)) ([cac6076](https://github.com/openfoodfacts/openfoodfacts-dart/commit/cac6076dd9a830e8d00f143e49d5b07ef6c81d3d))

## [3.21.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.20.0...v3.21.0) (2025-03-29)


### Features

* Add localized fields for conservation conditions and customer service in Product object ([#1020](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1020)) ([210a0a3](https://github.com/openfoodfacts/openfoodfacts-dart/commit/210a0a3eb68dda13083ae6b329605242596103f3))
* added editable product field "traces" ([#1052](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1052)) ([7e921b5](https://github.com/openfoodfacts/openfoodfacts-dart/commit/7e921b585395e3f57ff87b0746c6ee3ad7edbeb1))

## [3.20.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.19.0...v3.20.0) (2025-03-04)


### Features

* 1041 - add wiki url to countries ([#1047](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1047)) ([162abc2](https://github.com/openfoodfacts/openfoodfacts-dart/commit/162abc2996771186c854bcb163034be3c59a2362))
* added product fields 'data_quality_{*_}tags' ([#1033](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1033)) ([8d12daf](https://github.com/openfoodfacts/openfoodfacts-dart/commit/8d12daf081dfe04205ea59fd397fd8fe83230036))


### Bug Fixes

* 1045 - OSM fields now nullable and discountType for Price ([#1046](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1046)) ([1315638](https://github.com/openfoodfacts/openfoodfacts-dart/commit/1315638e56a54cd7c0153cd432247deaec7e1db2))
* ability to empty packagings list ([#1043](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1043)) ([ad7c276](https://github.com/openfoodfacts/openfoodfacts-dart/commit/ad7c2760ffe40afb7c50df90596bdbc967882169))

## [3.19.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.18.1...v3.19.0) (2025-01-27)


### Features

* 1003 - new price type field ([#1016](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1016)) ([5f7b911](https://github.com/openfoodfacts/openfoodfacts-dart/commit/5f7b9117b721f0568ba80e296b47fd3f1e5f5fe3))
* 1011 - new "getPriceProducts" method ([#1012](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1012)) ([c583648](https://github.com/openfoodfacts/openfoodfacts-dart/commit/c5836487b196f2b5b6d46e853af4f28ed8fdbd33))
* Added robotoff nutrient extraction ([#1026](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1026)) ([cadc27d](https://github.com/openfoodfacts/openfoodfacts-dart/commit/cadc27d05eec50d190492db71dd951c846fb5afc))

## [3.18.1](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.18.0...v3.18.1) (2024-12-01)


### Bug Fixes

* 1007 - no more lint warnings ([#1008](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1008)) ([addf22b](https://github.com/openfoodfacts/openfoodfacts-dart/commit/addf22b7be28eb6ce7342cc21849678262eca6c9))

## [3.18.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.17.1...v3.18.0) (2024-11-29)


### Features

* 995 - support of the new "product type" filter for "get product" ([#1004](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1004)) ([032a547](https://github.com/openfoodfacts/openfoodfacts-dart/commit/032a547e6a35aff308f5b9bff96e117434d92350))
* 999 - added "bool? product.isImageLocked" method ([#1000](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1000)) ([8a01b5c](https://github.com/openfoodfacts/openfoodfacts-dart/commit/8a01b5c9a1a280c96cb936868ed991cd2764fdc7))


### Bug Fixes

* contributor correctly displayed ([#1005](https://github.com/openfoodfacts/openfoodfacts-dart/issues/1005)) ([7a9c761](https://github.com/openfoodfacts/openfoodfacts-dart/commit/7a9c7611e943f26c351054af7c722615cf6b71d1))
* for online price locations, no OSM fields ([#997](https://github.com/openfoodfacts/openfoodfacts-dart/issues/997)) ([43bb499](https://github.com/openfoodfacts/openfoodfacts-dart/commit/43bb4993c430ad94ceb220d1bfece0bf1b02fb2e))

## [3.17.1](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.17.0...v3.17.1) (2024-11-21)


### Bug Fixes

* product_type not included when null ([#996](https://github.com/openfoodfacts/openfoodfacts-dart/issues/996)) ([5ba66a0](https://github.com/openfoodfacts/openfoodfacts-dart/commit/5ba66a060be6b4ee9974e5191311b8aff2168fc1))

## [3.17.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.16.0...v3.17.0) (2024-11-18)


### Features

* 986 - new Prices fields ([#987](https://github.com/openfoodfacts/openfoodfacts-dart/issues/987)) ([edd18af](https://github.com/openfoodfacts/openfoodfacts-dart/commit/edd18af64333cbdff03ef25b32fee0c476d438c7))
* 990 - new knowledge panel "halfWidthOnMobile" field ([#992](https://github.com/openfoodfacts/openfoodfacts-dart/issues/992)) ([09d203a](https://github.com/openfoodfacts/openfoodfacts-dart/commit/09d203a78fe8b6cd7267fe711e82e6ce6d2d4f36))
* new web folder structure for images ([#984](https://github.com/openfoodfacts/openfoodfacts-dart/issues/984)) ([b99f119](https://github.com/openfoodfacts/openfoodfacts-dart/commit/b99f1193748b2c0ebcd3fbee931822414bc88c85))
* product_type as new product field ([#994](https://github.com/openfoodfacts/openfoodfacts-dart/issues/994)) ([12e72b4](https://github.com/openfoodfacts/openfoodfacts-dart/commit/12e72b4a399eb270fd4a975a5b7b64c27164f55c))

## [3.16.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.15.0...v3.16.0) (2024-10-04)


### Features

* 978 - new prices features (thumbnails, stats) ([#982](https://github.com/openfoodfacts/openfoodfacts-dart/issues/982)) ([b007587](https://github.com/openfoodfacts/openfoodfacts-dart/commit/b007587c2a3a5906c96375ec788f938296457781))


### Bug Fixes

* Update github-projects.yml for OPF ([#980](https://github.com/openfoodfacts/openfoodfacts-dart/issues/980)) ([0d3f6fc](https://github.com/openfoodfacts/openfoodfacts-dart/commit/0d3f6fcc5bee067bf92c218b1f05ddc661771970))

## [3.15.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.14.0...v3.15.0) (2024-09-18)


### Features

* 972 - new "product_type" field for Product ([#973](https://github.com/openfoodfacts/openfoodfacts-dart/issues/973)) ([3613a0e](https://github.com/openfoodfacts/openfoodfacts-dart/commit/3613a0ec2ecc987e4c7078ace20c42a05c3c5fa6))

## [3.14.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.13.0...v3.14.0) (2024-09-07)


### Features

* edit methods for folksonomy ([#967](https://github.com/openfoodfacts/openfoodfacts-dart/issues/967)) ([3775abb](https://github.com/openfoodfacts/openfoodfacts-dart/commit/3775abb5f3619efa683e7382df24c2021df90b40))


### Bug Fixes

* 970 - refactored around new Prices API ([#971](https://github.com/openfoodfacts/openfoodfacts-dart/issues/971)) ([a8c696b](https://github.com/openfoodfacts/openfoodfacts-dart/commit/a8c696bae5a0453559b3cf745ec00ec5dcd5d08c))

## [3.13.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.12.0...v3.13.0) (2024-08-13)


### Features

* 893 - 4 new fields for user ([#903](https://github.com/openfoodfacts/openfoodfacts-dart/issues/903)) ([a7e195b](https://github.com/openfoodfacts/openfoodfacts-dart/commit/a7e195b44848067267dafb38b0988459caebb956))
* 951 - new method User.getUserWikiPage ([#955](https://github.com/openfoodfacts/openfoodfacts-dart/issues/955)) ([f57e51c](https://github.com/openfoodfacts/openfoodfacts-dart/commit/f57e51c7b768a31f46493092ae0dea0919ff1a6d))
* 956 - added product owner fields ([#961](https://github.com/openfoodfacts/openfoodfacts-dart/issues/961)) ([bd3202b](https://github.com/openfoodfacts/openfoodfacts-dart/commit/bd3202b1d7c39b15675ee5dcb9b850bdfa04b0b3))
* 962 - link to add a discussion topic on the wiki ([#963](https://github.com/openfoodfacts/openfoodfacts-dart/issues/963)) ([1e357ce](https://github.com/openfoodfacts/openfoodfacts-dart/commit/1e357ce3ebd6871e538c4fca10d19e4d91c9da4f))


### Bug Fixes

* 937 - removed home-made user agent header when for web ([#950](https://github.com/openfoodfacts/openfoodfacts-dart/issues/950)) ([b7da12b](https://github.com/openfoodfacts/openfoodfacts-dart/commit/b7da12b58d936b3778465c5a31887bda41e2084b))
* 941 - respect rate-limits during integration tests ([#943](https://github.com/openfoodfacts/openfoodfacts-dart/issues/943)) ([881dc5b](https://github.com/openfoodfacts/openfoodfacts-dart/commit/881dc5bc6e691083e5993e325b3ca278033ef179))

## [3.12.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.11.0...v3.12.0) (2024-07-02)


### Features

* 942 - new methods updatePrice, updateProof; new proof parameters ([#946](https://github.com/openfoodfacts/openfoodfacts-dart/issues/946)) ([fbcf7f0](https://github.com/openfoodfacts/openfoodfacts-dart/commit/fbcf7f05dcc81a83d2d74e453b701b16cd18f0ee))

## [3.11.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.10.0...v3.11.0) (2024-06-07)


### Features

* 890 - new method getLocalizedCountryNames ([#904](https://github.com/openfoodfacts/openfoodfacts-dart/issues/904)) ([0fa5941](https://github.com/openfoodfacts/openfoodfacts-dart/commit/0fa59410a1df3e31b0cb2bbe8404b585938f65fa))


### Bug Fixes

* 900 - for KnowledgePanelActionElement html is now optional ([#901](https://github.com/openfoodfacts/openfoodfacts-dart/issues/901)) ([e4ec263](https://github.com/openfoodfacts/openfoodfacts-dart/commit/e4ec263a1c1dc309bfb47076870131afd5090aa1))
* 927 - minimum forced query version is now 2 ([#936](https://github.com/openfoodfacts/openfoodfacts-dart/issues/936)) ([260e482](https://github.com/openfoodfacts/openfoodfacts-dart/commit/260e48275aba37e52f11bbca72353ab58d1c066c))
* added "app_name" parameter for prices methods uploadProof and createPrice ([#938](https://github.com/openfoodfacts/openfoodfacts-dart/issues/938)) ([e4bd1ed](https://github.com/openfoodfacts/openfoodfacts-dart/commit/e4bd1ed091767c609e12066f08cfee05eea9cffe))

## [3.10.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.9.0...v3.10.0) (2024-05-22)


### Features

* 933 - added osm location fields (countryCode, osmKey, osmValue) ([#934](https://github.com/openfoodfacts/openfoodfacts-dart/issues/934)) ([f653f6a](https://github.com/openfoodfacts/openfoodfacts-dart/commit/f653f6ab049e6ec30c0726cfae576ede57e5ce46))

## [3.9.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.8.0...v3.9.0) (2024-05-17)


### Features

* 831 - prices methods getProofs, getProof and getUsers + fixed uploadProof ([#926](https://github.com/openfoodfacts/openfoodfacts-dart/issues/926)) ([baa1258](https://github.com/openfoodfacts/openfoodfacts-dart/commit/baa1258c71e38dfa194b568c5a20c70ee0dc6c6a))
* add localized additives and allergens ([#929](https://github.com/openfoodfacts/openfoodfacts-dart/issues/929)) ([9d17073](https://github.com/openfoodfacts/openfoodfacts-dart/commit/9d1707309ab035e3360740e5ef0772915c95120e))

## [3.8.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.7.0...v3.8.0) (2024-05-10)


### Features

* 922 - default currency for each country ([#923](https://github.com/openfoodfacts/openfoodfacts-dart/issues/923)) ([37fd612](https://github.com/openfoodfacts/openfoodfacts-dart/commit/37fd6122cbc16a7b8922f269da920169c1ada976))

## [3.7.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.6.1...v3.7.0) (2024-05-03)


### Features

* 919 - new field KnowledgePanelImageElement.link_url ([#920](https://github.com/openfoodfacts/openfoodfacts-dart/issues/920)) ([a161516](https://github.com/openfoodfacts/openfoodfacts-dart/commit/a161516cc209ea55d911e702a6573bb880879661))

## [3.6.1](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.6.0...v3.6.1) (2024-04-23)


### Bug Fixes

* trigger release please ([#917](https://github.com/openfoodfacts/openfoodfacts-dart/issues/917)) ([7a7f1dd](https://github.com/openfoodfacts/openfoodfacts-dart/commit/7a7f1ddfb8e073a675f555f69985a8e4cde4a33b))

## [3.6.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.5.0...v3.6.0) (2024-04-19)


### Features

* Allow to receive a cookie and send it later ([#911](https://github.com/openfoodfacts/openfoodfacts-dart/issues/911)) ([ff9c7a8](https://github.com/openfoodfacts/openfoodfacts-dart/commit/ff9c7a88fd04c402f32edebadc9f95ffafb03b7f))


### Bug Fixes

* auth label ([#912](https://github.com/openfoodfacts/openfoodfacts-dart/issues/912)) ([ceed92f](https://github.com/openfoodfacts/openfoodfacts-dart/commit/ceed92f20af5eb4e5e0b0dd409db79ad79d6e0e8))

## [3.5.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.4.0...v3.5.0) (2024-04-07)


### Features

* 831 - latest "prices" API changes ([#897](https://github.com/openfoodfacts/openfoodfacts-dart/issues/897)) ([88dada6](https://github.com/openfoodfacts/openfoodfacts-dart/commit/88dada65a91474e334568baa5217c100166ef07a))
* 831 - more parameters for the "get prices" API query ([#886](https://github.com/openfoodfacts/openfoodfacts-dart/issues/886)) ([820d145](https://github.com/openfoodfacts/openfoodfacts-dart/commit/820d145ca11d1a36ecbc800d61ce0a866aee78a1))
* 831 - new price methods like add price and upload proof ([#884](https://github.com/openfoodfacts/openfoodfacts-dart/issues/884)) ([7615fcb](https://github.com/openfoodfacts/openfoodfacts-dart/commit/7615fcb4c787f685169b7b2e9ef624ba064cdb6a))
* 831 - Prices getLocation, getPriceProduct, getStatus methods ([#855](https://github.com/openfoodfacts/openfoodfacts-dart/issues/855)) ([e18080b](https://github.com/openfoodfacts/openfoodfacts-dart/commit/e18080bdd1bbe17da4bbd1857dc3e2240abff388))
* 891 - new "uploaded timestamp" field for raw images ([#892](https://github.com/openfoodfacts/openfoodfacts-dart/issues/892)) ([56446da](https://github.com/openfoodfacts/openfoodfacts-dart/commit/56446dab9b9eaac15528668476a1a08bdb0cf7f9))
* 895 - added product field `'expiration_date'` ([#898](https://github.com/openfoodfacts/openfoodfacts-dart/issues/898)) ([7ec0a7e](https://github.com/openfoodfacts/openfoodfacts-dart/commit/7ec0a7e7d80ff4d31d624d8221580027c501b350))


### Bug Fixes

* folksonomy getProductTag may return 404 ([#881](https://github.com/openfoodfacts/openfoodfacts-dart/issues/881)) ([990cc67](https://github.com/openfoodfacts/openfoodfacts-dart/commit/990cc6707e80b9a89cbc822b6949b08fb8e2fa29))
* new format for the labeler ([#899](https://github.com/openfoodfacts/openfoodfacts-dart/issues/899)) ([d3ca5ea](https://github.com/openfoodfacts/openfoodfacts-dart/commit/d3ca5ea328cd6387c0213f574753ca3e52677f99))
* unit tests around category "beverages" ([#896](https://github.com/openfoodfacts/openfoodfacts-dart/issues/896)) ([40e8966](https://github.com/openfoodfacts/openfoodfacts-dart/commit/40e89666b70eb64de81c28e34d488bf16e7a9e96))

## [3.4.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.3.3...v3.4.0) (2024-02-06)


### Features

* 773 - new method "getProductNameBrandQuantity" ([#844](https://github.com/openfoodfacts/openfoodfacts-dart/issues/844)) ([2167bf9](https://github.com/openfoodfacts/openfoodfacts-dart/commit/2167bf9087c3583f5aaa35116705ff09647b5573))
* 878 - added the "obsolete" product field ([#879](https://github.com/openfoodfacts/openfoodfacts-dart/issues/879)) ([4cc49cd](https://github.com/openfoodfacts/openfoodfacts-dart/commit/4cc49cd67cb6b7f98291f86888deee85def9a60e))
* autocomplete manager for both TagTypes and TaxonomyNames ([#851](https://github.com/openfoodfacts/openfoodfacts-dart/issues/851)) ([6bb8deb](https://github.com/openfoodfacts/openfoodfacts-dart/commit/6bb8deb543adc45031e2de749060267174c48b7a))


### Bug Fixes

* unit tests about autocomplete ([#868](https://github.com/openfoodfacts/openfoodfacts-dart/issues/868)) ([7a1f4e6](https://github.com/openfoodfacts/openfoodfacts-dart/commit/7a1f4e639573e182e2a1dff5098e5741d7fc057c))

## [3.3.3](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.3.2...v3.3.3) (2024-01-31)


### Bug Fixes

* nutriment persize serving ([#873](https://github.com/openfoodfacts/openfoodfacts-dart/issues/873)) ([31f9fab](https://github.com/openfoodfacts/openfoodfacts-dart/commit/31f9fab611e58e130739a81a28b7536aff863679))
* added `added-sugars` nutrient ([#862](https://github.com/openfoodfacts/openfoodfacts-dart/issues/862))

## [3.3.2](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.3.1...v3.3.2) (2024-01-12)


### Bug Fixes

* unit test value + better json decode ([#865](https://github.com/openfoodfacts/openfoodfacts-dart/issues/865)) ([565c0fa](https://github.com/openfoodfacts/openfoodfacts-dart/commit/565c0fa3b2b859dcef282eb19336a8897c591c63))

## [3.3.1](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.3.0...v3.3.1) (2024-01-07)


### Bug Fixes

* 862 - added 18 nutrients ([#863](https://github.com/openfoodfacts/openfoodfacts-dart/issues/863)) ([dff0535](https://github.com/openfoodfacts/openfoodfacts-dart/commit/dff0535810baa74a97be278dfd19ff8d732d3145))

## [3.3.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.2.1...v3.3.0) (2023-12-24)


### Features

* 831 - Open Prices API - "get prices" ([#845](https://github.com/openfoodfacts/openfoodfacts-dart/issues/845)) ([eaeb1aa](https://github.com/openfoodfacts/openfoodfacts-dart/commit/eaeb1aa3abd427e524c1f85b560b97921fdfab05))
* simplified access to raw product images ([#839](https://github.com/openfoodfacts/openfoodfacts-dart/issues/839)) ([3350251](https://github.com/openfoodfacts/openfoodfacts-dart/commit/3350251481d17fccbd6b60ba8a8c95f021da6f10))


### Bug Fixes

* If `product.images` is `null`, `getProductImageIds`shouldn't crash ([#857](https://github.com/openfoodfacts/openfoodfacts-dart/issues/857)) ([02abab3](https://github.com/openfoodfacts/openfoodfacts-dart/commit/02abab364146cd8493f941ac861db907cf301359))
* unit test with updated expected values ([#858](https://github.com/openfoodfacts/openfoodfacts-dart/issues/858)) ([0482f63](https://github.com/openfoodfacts/openfoodfacts-dart/commit/0482f6342ea96f44cd988b44e82c20a3aeffbcff))

## [3.2.1](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.2.0...v3.2.1) (2023-12-03)


### Bug Fixes

* 5 topics ([#846](https://github.com/openfoodfacts/openfoodfacts-dart/issues/846)) ([44812d4](https://github.com/openfoodfacts/openfoodfacts-dart/commit/44812d485cca0bc989e8e7dd8bf1c432a1e91c3e))

## [3.2.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.1.0...v3.2.0) (2023-11-28)


### Features

* 620 - autocomplete for all taxonomy names and fuzziness levels ([#835](https://github.com/openfoodfacts/openfoodfacts-dart/issues/835)) ([046c418](https://github.com/openfoodfacts/openfoodfacts-dart/commit/046c4189a116fdd20b2e2100def665f07094a786))
* 620 - Elastic Search autocomplete for categories ([#834](https://github.com/openfoodfacts/openfoodfacts-dart/issues/834)) ([1672f1a](https://github.com/openfoodfacts/openfoodfacts-dart/commit/1672f1a01fc8055866ee30b1594940fda589d10b))
* 836 - localizable and clickable server error ([#837](https://github.com/openfoodfacts/openfoodfacts-dart/issues/837)) ([a40101c](https://github.com/openfoodfacts/openfoodfacts-dart/commit/a40101c2b0c0b8aefe2f761bf4718be31022c84b))
* new field pageCount for searchResult ([#823](https://github.com/openfoodfacts/openfoodfacts-dart/issues/823)) ([1d88bbf](https://github.com/openfoodfacts/openfoodfacts-dart/commit/1d88bbfac3411bfe150745034a4e28067628ac0f))
* new localized product fields for generic name ([#828](https://github.com/openfoodfacts/openfoodfacts-dart/issues/828)) ([a98cfcb](https://github.com/openfoodfacts/openfoodfacts-dart/commit/a98cfcb3d1e127b5a57d6a7e70db163906ac2661))


### Bug Fixes

* 829 - no more crash if the user name is not ASCII/ISO-8859-1 ([#830](https://github.com/openfoodfacts/openfoodfacts-dart/issues/830)) ([8a23aee](https://github.com/openfoodfacts/openfoodfacts-dart/commit/8a23aeef41307fd85d5f119da0fd60470b6d39db))

## [3.1.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v3.0.0...v3.1.0) (2023-10-28)


### Features

* 810 - 6 new localized product fields ([#811](https://github.com/openfoodfacts/openfoodfacts-dart/issues/811)) ([df85a38](https://github.com/openfoodfacts/openfoodfacts-dart/commit/df85a38fac6bf9a7fac047d227a05af09d91ebff))


### Bug Fixes

* 816 - use localized versions of productName and ingredientsText ([#817](https://github.com/openfoodfacts/openfoodfacts-dart/issues/817)) ([60f7d1e](https://github.com/openfoodfacts/openfoodfacts-dart/commit/60f7d1eb9679e226ec1f56e53ba6d4966bfa93f4))

## [3.0.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v2.10.1...v3.0.0) (2023-09-30)


### ⚠ BREAKING CHANGES

* 801 - more url flexibility with non static UriHelper ([#803](https://github.com/openfoodfacts/openfoodfacts-dart/issues/803))
* fix for the uk/gb country code case ([#795](https://github.com/openfoodfacts/openfoodfacts-dart/issues/795))
* A valid user agent is now required ([#790](https://github.com/openfoodfacts/openfoodfacts-dart/issues/790))
* removed deprecated code ([#791](https://github.com/openfoodfacts/openfoodfacts-dart/issues/791))
* 742 - robotoff - countries instead of country ([#792](https://github.com/openfoodfacts/openfoodfacts-dart/issues/792))

### Features

* 69 - method to get a server type from its off tag ([#796](https://github.com/openfoodfacts/openfoodfacts-dart/issues/796)) ([0bd8f90](https://github.com/openfoodfacts/openfoodfacts-dart/commit/0bd8f90484ce1aa6d054162ffc9ddbacf1cc0029))
* 801 - more url flexibility with non static UriHelper ([#803](https://github.com/openfoodfacts/openfoodfacts-dart/issues/803)) ([7753cb0](https://github.com/openfoodfacts/openfoodfacts-dart/commit/7753cb063e04b923a7d7f5fa0d54a9a2b3f7575f))
* 802 - new "get product" method specific to OBF OPF OPFF ([#806](https://github.com/openfoodfacts/openfoodfacts-dart/issues/806)) ([e824de2](https://github.com/openfoodfacts/openfoodfacts-dart/commit/e824de2d334ab99e3d214759314970ffcb9c0644))
* A valid user agent is now required ([#790](https://github.com/openfoodfacts/openfoodfacts-dart/issues/790)) ([a26ec2a](https://github.com/openfoodfacts/openfoodfacts-dart/commit/a26ec2adaf5b7a1773b9c93ccf7b5e274b6100c5))
* insight - method to get an insight annotation from an int value ([#797](https://github.com/openfoodfacts/openfoodfacts-dart/issues/797)) ([fdc6381](https://github.com/openfoodfacts/openfoodfacts-dart/commit/fdc638151753ab64ed2d8dd497b7794c5563c4f5))
* method to get the Uri host (e.g. for ping) ([#800](https://github.com/openfoodfacts/openfoodfacts-dart/issues/800)) ([081f0b9](https://github.com/openfoodfacts/openfoodfacts-dart/commit/081f0b9921ee0128cf7b91c8525fc1599f3d9a76))
* product "getAttribute" method ([#799](https://github.com/openfoodfacts/openfoodfacts-dart/issues/799)) ([a179dc5](https://github.com/openfoodfacts/openfoodfacts-dart/commit/a179dc516ad1dcc75eda4f70eb4d86a535cdbcfa))
* specified minimum size for uploaded images (for pre-checks) ([#798](https://github.com/openfoodfacts/openfoodfacts-dart/issues/798)) ([3cf14f2](https://github.com/openfoodfacts/openfoodfacts-dart/commit/3cf14f2c624a97c3c67b4d7c379d93f0915042bd))


### Bug Fixes

* 742 - robotoff - countries instead of country ([#792](https://github.com/openfoodfacts/openfoodfacts-dart/issues/792)) ([8582519](https://github.com/openfoodfacts/openfoodfacts-dart/commit/8582519b3dcc8e7341ab46ebb4d5c1adf95cef6b))
* fix for the uk/gb country code case ([#795](https://github.com/openfoodfacts/openfoodfacts-dart/issues/795)) ([fc2e907](https://github.com/openfoodfacts/openfoodfacts-dart/commit/fc2e907a6217bad13522438a5eb30b2d74413c07))
* removed deprecated code ([#791](https://github.com/openfoodfacts/openfoodfacts-dart/issues/791)) ([8d01168](https://github.com/openfoodfacts/openfoodfacts-dart/commit/8d011687036e0b3ae622c0a354cefbc6c39a27f3))

## [2.10.1](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v2.10.0...v2.10.1) (2023-08-17)


### Bug Fixes

* reset password checks with languages ([#787](https://github.com/openfoodfacts/openfoodfacts-dart/issues/787)) ([0fee449](https://github.com/openfoodfacts/openfoodfacts-dart/commit/0fee44994f1e236748ccec989f87053b5011e972))

## [2.10.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v2.9.0...v2.10.0) (2023-08-12)


### Features

* Reset password: allow to receive "translated" email ([#781](https://github.com/openfoodfacts/openfoodfacts-dart/issues/781)) ([a82a699](https://github.com/openfoodfacts/openfoodfacts-dart/commit/a82a699110f79a0fc0ab70d9d1267d5cdd6332dc))


### Bug Fixes

* unit test values ([#783](https://github.com/openfoodfacts/openfoodfacts-dart/issues/783)) ([61c1ec1](https://github.com/openfoodfacts/openfoodfacts-dart/commit/61c1ec17903775e6873d917a85e3da0bdeff71e6))

## [2.9.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v2.8.0...v2.9.0) (2023-08-09)


### Features

* Multipart requests: ensure to always get the full response ([#779](https://github.com/openfoodfacts/openfoodfacts-dart/issues/779)) ([e53c7fd](https://github.com/openfoodfacts/openfoodfacts-dart/commit/e53c7fd91d67712f065be54974d09b8ded8b912c))

## [2.8.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v2.7.4...v2.8.0) (2023-08-08)


### Features

* Registration/Password lost: better catch 504 errors from the server ([#777](https://github.com/openfoodfacts/openfoodfacts-dart/issues/777)) ([8cd4a35](https://github.com/openfoodfacts/openfoodfacts-dart/commit/8cd4a35c6f97678a0647f2c3b262df4ef11ca77c))


### Bug Fixes

* password reset not working ([#774](https://github.com/openfoodfacts/openfoodfacts-dart/issues/774)) ([8792510](https://github.com/openfoodfacts/openfoodfacts-dart/commit/8792510b1898302c49955131fd34164887ca2296))

## [2.7.4](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v2.7.3...v2.7.4) (2023-08-03)


### Bug Fixes

* 764 - upgraded sdk and http dependency ([#770](https://github.com/openfoodfacts/openfoodfacts-dart/issues/770)) ([adcd147](https://github.com/openfoodfacts/openfoodfacts-dart/commit/adcd147b22181847b5f4fcab38b4b1dc56250af5))

## [2.7.3](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v2.7.2...v2.7.3) (2023-07-20)


### Bug Fixes

* issue with converting LocalizedTags to JSON ([#766](https://github.com/openfoodfacts/openfoodfacts-dart/issues/766)) ([80c3ddb](https://github.com/openfoodfacts/openfoodfacts-dart/commit/80c3ddb3b5fa68643b36b685a80ce01f13130f5b))

## [2.7.2](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v2.7.1...v2.7.2) (2023-07-19)


### Bug Fixes

* issue with JSON conversion of packagings data ([#762](https://github.com/openfoodfacts/openfoodfacts-dart/issues/762)) ([01c1d7b](https://github.com/openfoodfacts/openfoodfacts-dart/commit/01c1d7b29da50dbaf17a0a375a54c34e7eee30a4))

## [2.7.1](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v2.7.0...v2.7.1) (2023-07-12)


### Bug Fixes

* fixed unit tests ([#755](https://github.com/openfoodfacts/openfoodfacts-dart/issues/755)) ([60bd0ee](https://github.com/openfoodfacts/openfoodfacts-dart/commit/60bd0ee49a0e5fa6279a2f0a0135d43e155f9711))

## [2.7.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v2.6.0...v2.7.0) (2023-07-12)


### Features

* Allow to pass `insight_types` to `api/v1/questions/$barcode` ([#748](https://github.com/openfoodfacts/openfoodfacts-dart/issues/748)) ([cf9dd14](https://github.com/openfoodfacts/openfoodfacts-dart/commit/cf9dd14edf7a3a81f695ec6aa5b5d9ce919fd2c6))
* Allow to pass a country and/or a language to the `register` user method ([#754](https://github.com/openfoodfacts/openfoodfacts-dart/issues/754)) ([05c5c12](https://github.com/openfoodfacts/openfoodfacts-dart/commit/05c5c126f9c1fe79599ffc44cc1abbeb48d47a94))


### Bug Fixes

* get user products tests ([#749](https://github.com/openfoodfacts/openfoodfacts-dart/issues/749)) ([38c4695](https://github.com/openfoodfacts/openfoodfacts-dart/commit/38c4695b3a6460cdcacc93e86507e41c826d5737))
* ImageHelper refactoring ([#751](https://github.com/openfoodfacts/openfoodfacts-dart/issues/751)) ([ce3f319](https://github.com/openfoodfacts/openfoodfacts-dart/commit/ce3f319588ae896ae753e3c40b92983855582393))

## [2.6.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v2.5.2...v2.6.0) (2023-06-14)


### Features

* 741 - new parameters for Robotoff ([#743](https://github.com/openfoodfacts/openfoodfacts-dart/issues/743)) ([77c01de](https://github.com/openfoodfacts/openfoodfacts-dart/commit/77c01de3efdceceee63e95d8a7bd8872bea36563))

## [2.5.2](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v2.5.1...v2.5.2) (2023-06-03)


### Bug Fixes

* "InsightAnnotation" with better enum syntax ([#737](https://github.com/openfoodfacts/openfoodfacts-dart/issues/737)) ([30601b1](https://github.com/openfoodfacts/openfoodfacts-dart/commit/30601b19bd321c2d35ea1cf4745fc542aa96bc8c))
* new "KP action" enum ([#730](https://github.com/openfoodfacts/openfoodfacts-dart/issues/730))

## [2.5.1](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v2.5.0...v2.5.1) (2023-05-21)


### Bug Fixes

* typo for mono and poly unsaturated fat tags ([#732](https://github.com/openfoodfacts/openfoodfacts-dart/issues/732)) ([04b0f16](https://github.com/openfoodfacts/openfoodfacts-dart/commit/04b0f16b855fbdf3d52794756e139519ee4bc1c5))

## [2.5.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v2.4.0...v2.5.0) (2023-04-16)


### Features

* 719 - Suggestion Manager with suggestions for the latest input ([#720](https://github.com/openfoodfacts/openfoodfacts-dart/issues/720)) ([5a31a09](https://github.com/openfoodfacts/openfoodfacts-dart/commit/5a31a09e43d9291a071cc51d4bf885f6655e76a9))


### Bug Fixes

* 715 - downgraded "path" in order to match "flutter_test" ([#725](https://github.com/openfoodfacts/openfoodfacts-dart/issues/725)) ([58d9a10](https://github.com/openfoodfacts/openfoodfacts-dart/commit/58d9a10dffc07f17bc9368fe345f5266631a0218))
* Refactor Robotoff methods ([#723](https://github.com/openfoodfacts/openfoodfacts-dart/issues/723)) ([7a71cbb](https://github.com/openfoodfacts/openfoodfacts-dart/commit/7a71cbb4e4cbfb0e4575f706265699f8302e923a))
* robotoff deprecated method calls in tests ([#724](https://github.com/openfoodfacts/openfoodfacts-dart/issues/724)) ([1cc8f18](https://github.com/openfoodfacts/openfoodfacts-dart/commit/1cc8f18d1d85230bfd88b1a91f43384b45dccd26))

## [2.4.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v2.3.1...v2.4.0) (2023-03-08)


### Features

* 557 - added 6 product fields ([#709](https://github.com/openfoodfacts/openfoodfacts-dart/issues/709)) ([2cb48b1](https://github.com/openfoodfacts/openfoodfacts-dart/commit/2cb48b1da481435b3cbdd75c470522c7b9c187f2))


### Bug Fixes

* 712 - optional User parameter for get random robotoff questions ([#713](https://github.com/openfoodfacts/openfoodfacts-dart/issues/713)) ([8ff23d2](https://github.com/openfoodfacts/openfoodfacts-dart/commit/8ff23d2bc2242b83e94b5cc3f60b28da373eb7d2))

## [2.3.1](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v2.3.0...v2.3.1) (2023-02-18)


### Bug Fixes

* rollback to dart 2.17 / flutter 3.0.5 ([#705](https://github.com/openfoodfacts/openfoodfacts-dart/issues/705)) ([5c15fd0](https://github.com/openfoodfacts/openfoodfacts-dart/commit/5c15fd04f58d4169eaa2650f74b72fef70ede697))

## [2.3.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v2.2.1...v2.3.0) (2023-02-16)


### Features

* 695 - New API V3 suggestions for taxonomies ([#696](https://github.com/openfoodfacts/openfoodfacts-dart/issues/696)) ([c0ffe94](https://github.com/openfoodfacts/openfoodfacts-dart/commit/c0ffe9412f0ab3da411c0dbcbd33c15e589d3bfe))
* 699 - new class MatchedScoreV2 with better perf than MatchedProductV2 ([#702](https://github.com/openfoodfacts/openfoodfacts-dart/issues/702)) ([5a3dba9](https://github.com/openfoodfacts/openfoodfacts-dart/commit/5a3dba918df6a424832069123bcca97e20ea23f0))

## [2.2.1](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v2.2.0...v2.2.1) (2023-01-27)


### Bug Fixes

* 691 - implemented "imagesToJson" ([#693](https://github.com/openfoodfacts/openfoodfacts-dart/issues/693)) ([316b19d](https://github.com/openfoodfacts/openfoodfacts-dart/commit/316b19d2e5f0de51ee74c87e732fece171120082))

## [2.2.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v2.1.2...v2.2.0) (2023-01-26)


### Features

* 688 - new method "getProductImageIds" ([#689](https://github.com/openfoodfacts/openfoodfacts-dart/issues/689)) ([71e4067](https://github.com/openfoodfacts/openfoodfacts-dart/commit/71e40678ccdfbf4dd375d96b568dc7775b5bbb0c))

## [2.1.2](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v2.1.1...v2.1.2) (2023-01-09)


### Bug Fixes

* correct spelling of User-Agent ([#686](https://github.com/openfoodfacts/openfoodfacts-dart/issues/686)) ([67f1583](https://github.com/openfoodfacts/openfoodfacts-dart/commit/67f15830fb5340998b092a277736750430437e4d))

## [2.1.1](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v2.1.0...v2.1.1) (2023-01-09)


### Bug Fixes

* more read-only tests on PROD env ([#683](https://github.com/openfoodfacts/openfoodfacts-dart/issues/683)) ([cd5cf06](https://github.com/openfoodfacts/openfoodfacts-dart/commit/cd5cf06835f9bc129fb3b78a24c336f5f9f970b6))

## [2.1.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v2.0.1...v2.1.0) (2023-01-05)


### Features

* Start new documentation ([Check out here](https://github.com/openfoodfacts/openfoodfacts-dart#readme)) ([#663](https://github.com/openfoodfacts/openfoodfacts-dart/issues/663)) ([7d12409](https://github.com/openfoodfacts/openfoodfacts-dart/commit/7d124091488698cc975d26550869f14604d9bbfb))


### Bug Fixes

* docs for user data query ([#680](https://github.com/openfoodfacts/openfoodfacts-dart/issues/680)) ([fcb0fc7](https://github.com/openfoodfacts/openfoodfacts-dart/commit/fcb0fc7156aa149cc6b6183e2528c6e602ab36e0))
* fixed lint error ([#674](https://github.com/openfoodfacts/openfoodfacts-dart/issues/674)) ([c947420](https://github.com/openfoodfacts/openfoodfacts-dart/commit/c94742001d627823afc2c841697f4d1d46540522))

## [2.0.1](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v2.0.0...v2.0.1) (2023-01-03)


### Bug Fixes

* 643 - updated the copyright year in the LICENSE ([#672](https://github.com/openfoodfacts/openfoodfacts-dart/issues/672)) ([a34ab62](https://github.com/openfoodfacts/openfoodfacts-dart/commit/a34ab62be4df426baff858f091d30ae8f0f3c789))

## [2.0.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.30.1...v2.0.0) (2023-01-01)


### ⚠ BREAKING CHANGES

* 658 - api version is now required for barcode and search queries ([#667](https://github.com/openfoodfacts/openfoodfacts-dart/issues/667))
* 450 - finalizing the breaking changes ([#656](https://github.com/openfoodfacts/openfoodfacts-dart/issues/656))
* 450 - import only "openfoodfacts.dart"; all code in "src" folder ([#655](https://github.com/openfoodfacts/openfoodfacts-dart/issues/655))
* 450 - Name source files using "lowercase_with_underscores" ([#653](https://github.com/openfoodfacts/openfoodfacts-dart/issues/653))

### Features

* 450 - import only "openfoodfacts.dart"; all code in "src" folder ([#655](https://github.com/openfoodfacts/openfoodfacts-dart/issues/655)) ([d05d49c](https://github.com/openfoodfacts/openfoodfacts-dart/commit/d05d49c9d058591e8f6b97530e1ce91e8b7b03b8))
* 450 - Name source files using "lowercase_with_underscores" ([#653](https://github.com/openfoodfacts/openfoodfacts-dart/issues/653)) ([cc4eb2c](https://github.com/openfoodfacts/openfoodfacts-dart/commit/cc4eb2cd2fffb88945270b74ab08334f74667354))
* 659 - support of product field "packagingsComplete" ([#664](https://github.com/openfoodfacts/openfoodfacts-dart/issues/664)) ([ddd61a3](https://github.com/openfoodfacts/openfoodfacts-dart/commit/ddd61a37662936798951ca82e37ba0f40ca23c51))
* 662 - new packaging fields "quantityPerUnit" and weightMeasured" ([#665](https://github.com/openfoodfacts/openfoodfacts-dart/issues/665)) ([c5335b7](https://github.com/openfoodfacts/openfoodfacts-dart/commit/c5335b7b404dc0b48dd1e0eea73aa39b8942a0de))


### Bug Fixes

* 617 - user related queries now support api v3 ([#666](https://github.com/openfoodfacts/openfoodfacts-dart/issues/666)) ([11f678a](https://github.com/openfoodfacts/openfoodfacts-dart/commit/11f678a2c4377d347e1575d2b604929c5e2b3275))
* 650 - less server demanding nova integration test ([#668](https://github.com/openfoodfacts/openfoodfacts-dart/issues/668)) ([b6379ce](https://github.com/openfoodfacts/openfoodfacts-dart/commit/b6379ce90bbfce994102c7dcd96632139f3959dc))


### Code Refactoring

* 450 - finalizing the breaking changes ([#656](https://github.com/openfoodfacts/openfoodfacts-dart/issues/656)) ([c8e8e37](https://github.com/openfoodfacts/openfoodfacts-dart/commit/c8e8e373fee914b397eee6c8764bd094f9f086b1))
* 658 - api version is now required for barcode and search queries ([#667](https://github.com/openfoodfacts/openfoodfacts-dart/issues/667)) ([c7f3b1d](https://github.com/openfoodfacts/openfoodfacts-dart/commit/c7f3b1daeded3c4eb8429657b94aadd0de086290))

## [1.30.1](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.30.0...v1.30.1) (2022-12-25)


### Bug Fixes

* 548 - "LICENSE" refactoring ([#651](https://github.com/openfoodfacts/openfoodfacts-dart/issues/651)) ([ce2b531](https://github.com/openfoodfacts/openfoodfacts-dart/commit/ce2b53103f6916bf0e46aab661c603195e6b364e))

## [1.30.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.29.0...v1.30.0) (2022-12-25)


### Features

* 539 - specific test for nova group filter ([#646](https://github.com/openfoodfacts/openfoodfacts-dart/issues/646)) ([44dfd2d](https://github.com/openfoodfacts/openfoodfacts-dart/commit/44dfd2da8025e480b0c0f7ec486184476f13c134))
* 539 - taxonomy for Nova groups ([#645](https://github.com/openfoodfacts/openfoodfacts-dart/issues/645)) ([5bf2959](https://github.com/openfoodfacts/openfoodfacts-dart/commit/5bf2959ab40f3e157b1dd4cf3e01b8248601a443))
* 548 - License "refactoring" ([#642](https://github.com/openfoodfacts/openfoodfacts-dart/issues/642)) ([18f5c6f](https://github.com/openfoodfacts/openfoodfacts-dart/commit/18f5c6f9b37b308ac8e0991c50fb57b738867007))
* 617 - new "save packagings V3" feature ([#640](https://github.com/openfoodfacts/openfoodfacts-dart/issues/640)) ([55ffbf2](https://github.com/openfoodfacts/openfoodfacts-dart/commit/55ffbf23f7e2ec757e8324d38da9fdaaeb8f7f1f))
* 648 - new method "Nutriments.isEmpty" ([#649](https://github.com/openfoodfacts/openfoodfacts-dart/issues/649)) ([d04e9eb](https://github.com/openfoodfacts/openfoodfacts-dart/commit/d04e9eb0be3cc34322ebb3e8d3dfd2c8cc6dfdb8))


### Bug Fixes

* 634 - mapped tag 'energy' to Nutrient energyKj. ([#644](https://github.com/openfoodfacts/openfoodfacts-dart/issues/644)) ([3957139](https://github.com/openfoodfacts/openfoodfacts-dart/commit/39571396d36385a16aa636a7b400c8ed69eb3dc7))

## [1.29.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.28.0...v1.29.0) (2022-12-09)


### Features

* 618 - added 6 contribution fields ([#636](https://github.com/openfoodfacts/openfoodfacts-dart/issues/636)) ([fcfa446](https://github.com/openfoodfacts/openfoodfacts-dart/commit/fcfa4469d9c563c25d89596b72bfeca5a5c61f50))
* API V3 now supported for "get product" ([#633](https://github.com/openfoodfacts/openfoodfacts-dart/issues/633)) ([e118386](https://github.com/openfoodfacts/openfoodfacts-dart/commit/e118386dcce75cd877ed13873136c421dfe50b09))


### Bug Fixes

* 575 - less expected populated fields from Robotoff ([#639](https://github.com/openfoodfacts/openfoodfacts-dart/issues/639)) ([88edf86](https://github.com/openfoodfacts/openfoodfacts-dart/commit/88edf86683e804be38e67a2f62e37f94cc686412))
* Fix Badges ([#632](https://github.com/openfoodfacts/openfoodfacts-dart/issues/632)) ([27f1d87](https://github.com/openfoodfacts/openfoodfacts-dart/commit/27f1d87cb5d0bf3218df86d69334e7d96cc5d4ef))

## [1.28.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.27.1...v1.28.0) (2022-11-22)


### Features

* [#596](https://github.com/openfoodfacts/openfoodfacts-dart/issues/596) - added Origin Taxonomy ([#608](https://github.com/openfoodfacts/openfoodfacts-dart/issues/608)) ([bfe0f11](https://github.com/openfoodfacts/openfoodfacts-dart/commit/bfe0f1171b6f3a2b12d6d93a6613ced1ed2543d5))
* [#605](https://github.com/openfoodfacts/openfoodfacts-dart/issues/605) - taxonomy - support of packaging materials and shapes ([#610](https://github.com/openfoodfacts/openfoodfacts-dart/issues/610)) ([43f83a9](https://github.com/openfoodfacts/openfoodfacts-dart/commit/43f83a97749442548cf68f5b1e0791483367431f))
* [#614](https://github.com/openfoodfacts/openfoodfacts-dart/issues/614) - taxonomy - support of packaging recycling ([#615](https://github.com/openfoodfacts/openfoodfacts-dart/issues/615)) ([716db4d](https://github.com/openfoodfacts/openfoodfacts-dart/commit/716db4d0cec3373de1250fe383c79b142f189b93))


### Bug Fixes

* [#223](https://github.com/openfoodfacts/openfoodfacts-dart/issues/223) - deprecated method getIngredientSpellingCorrection ([#627](https://github.com/openfoodfacts/openfoodfacts-dart/issues/627)) ([9da441f](https://github.com/openfoodfacts/openfoodfacts-dart/commit/9da441f4e930dd74ebff3547ed6ea1858403cf68))
* [#571](https://github.com/openfoodfacts/openfoodfacts-dart/issues/571) - last step of migration of enums to dart 2.17 ([#623](https://github.com/openfoodfacts/openfoodfacts-dart/issues/623)) ([cc1b388](https://github.com/openfoodfacts/openfoodfacts-dart/commit/cc1b388e726d8d2e3ea1883afdb5cdbadc7b66a8))
* [#571](https://github.com/openfoodfacts/openfoodfacts-dart/issues/571) - new enum upgrades to dart 2.17 ([#621](https://github.com/openfoodfacts/openfoodfacts-dart/issues/621)) ([dc2dfc3](https://github.com/openfoodfacts/openfoodfacts-dart/commit/dc2dfc3ebc72ff99529335926fab17fd49e9390e))
* [#609](https://github.com/openfoodfacts/openfoodfacts-dart/issues/609) - fix of failed getProduct integration test ([#616](https://github.com/openfoodfacts/openfoodfacts-dart/issues/616)) ([067752e](https://github.com/openfoodfacts/openfoodfacts-dart/commit/067752e5630413de25ad6b869205b58dcb1a8e1c))
* [#625](https://github.com/openfoodfacts/openfoodfacts-dart/issues/625) - no user credentials in header if null ([#626](https://github.com/openfoodfacts/openfoodfacts-dart/issues/626)) ([8566fcf](https://github.com/openfoodfacts/openfoodfacts-dart/commit/8566fcfcdd2c67f0ee6914048dbf84f8ce50d67e))
* integrationTest with packaging recycling ([#622](https://github.com/openfoodfacts/openfoodfacts-dart/issues/622)) ([98a3deb](https://github.com/openfoodfacts/openfoodfacts-dart/commit/98a3debca5a05bbcda05d492753336f85c403930))

## [1.27.1](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.27.0...v1.27.1) (2022-11-06)


### Bug Fixes

* Added response for incorrect email ([#604](https://github.com/openfoodfacts/openfoodfacts-dart/issues/604)) ([663a461](https://github.com/openfoodfacts/openfoodfacts-dart/commit/663a461d03881abc021d5efa5578edfa8786c4b7))

## [1.27.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.26.2...v1.27.0) (2022-10-25)


### Features

* [#596](https://github.com/openfoodfacts/openfoodfacts-dart/issues/596) - implemented autocomplete for ORIGINS ([#597](https://github.com/openfoodfacts/openfoodfacts-dart/issues/597)) ([f39e398](https://github.com/openfoodfacts/openfoodfacts-dart/commit/f39e398a30e4f484230580fea053235957156e0d))
* [#602](https://github.com/openfoodfacts/openfoodfacts-dart/issues/602) - added the "website" product field ([#603](https://github.com/openfoodfacts/openfoodfacts-dart/issues/603)) ([e9fe00a](https://github.com/openfoodfacts/openfoodfacts-dart/commit/e9fe00ab947b91fe690705959ad38f951e020eb3))


### Bug Fixes

* [#507](https://github.com/openfoodfacts/openfoodfacts-dart/issues/507) - no more parameters in product URI ([#601](https://github.com/openfoodfacts/openfoodfacts-dart/issues/601)) ([313fd28](https://github.com/openfoodfacts/openfoodfacts-dart/commit/313fd28e39fdaeab5ed8dbaaa8eb4d49ed3f2908))
* [#598](https://github.com/openfoodfacts/openfoodfacts-dart/issues/598) - deprecated 2 "environment" fields ([#600](https://github.com/openfoodfacts/openfoodfacts-dart/issues/600)) ([5cb3ea3](https://github.com/openfoodfacts/openfoodfacts-dart/commit/5cb3ea3eaec51db77f7ee8b1f7f1efc591baef7f))

## [1.26.2](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.26.1...v1.26.2) (2022-10-23)


### Bug Fixes

* [#565](https://github.com/openfoodfacts/openfoodfacts-dart/issues/565) - added product field "nutrition data", better null value management ([#595](https://github.com/openfoodfacts/openfoodfacts-dart/issues/595)) ([6e2df43](https://github.com/openfoodfacts/openfoodfacts-dart/commit/6e2df43ecd626ba2c8e9f3fadf1b9f637bf82b34))
* [#592](https://github.com/openfoodfacts/openfoodfacts-dart/issues/592) - KnowledgePanelTextElement - 'type' instead of 'text_type' ([#593](https://github.com/openfoodfacts/openfoodfacts-dart/issues/593)) ([10f51cc](https://github.com/openfoodfacts/openfoodfacts-dart/commit/10f51cc835dbb0b1a200ed7851ef228c26a05d97))
* Sending credentials to robotff ([#590](https://github.com/openfoodfacts/openfoodfacts-dart/issues/590)) ([2b09926](https://github.com/openfoodfacts/openfoodfacts-dart/commit/2b099261197b7a0d0cf8e42ccea4d66fddf4a960))

## [1.26.1](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.26.0...v1.26.1) (2022-10-16)


### Bug Fixes

* Also return [LoginStatus] when not logged in ([#585](https://github.com/openfoodfacts/openfoodfacts-dart/issues/585)) ([e97f877](https://github.com/openfoodfacts/openfoodfacts-dart/commit/e97f877ade72389e2d3f5b4d8053710d0a5ea236))

## [1.26.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.25.0...v1.26.0) (2022-10-13)


### Features

* [#566](https://github.com/openfoodfacts/openfoodfacts-dart/issues/566) - refactored Nutriments as Map with new Nutrient class ([#570](https://github.com/openfoodfacts/openfoodfacts-dart/issues/570)) ([d30108f](https://github.com/openfoodfacts/openfoodfacts-dart/commit/d30108f6c73402773868b80333635ca18bfca1df))
* [#573](https://github.com/openfoodfacts/openfoodfacts-dart/issues/573) - getRandomRobotoffQuestion with optional insight types ([#574](https://github.com/openfoodfacts/openfoodfacts-dart/issues/574)) ([c8692c1](https://github.com/openfoodfacts/openfoodfacts-dart/commit/c8692c1a9cee9daf6de89b96b12c2d80161d3c2d))
* [#579](https://github.com/openfoodfacts/openfoodfacts-dart/issues/579) - new method to log in, that returns data about user ([#583](https://github.com/openfoodfacts/openfoodfacts-dart/issues/583)) ([7994f45](https://github.com/openfoodfacts/openfoodfacts-dart/commit/7994f45d8936a6833dfa733c255851b9518d3f65))


### Bug Fixes

* [#565](https://github.com/openfoodfacts/openfoodfacts-dart/issues/565) - added 'nutrition_data' flag and energy fields ([#568](https://github.com/openfoodfacts/openfoodfacts-dart/issues/568)) ([bbb149f](https://github.com/openfoodfacts/openfoodfacts-dart/commit/bbb149f26d16385e34e4e7dfee92c05947f9ca29))
* ImageHelper - new methods with ImageSize parameters + minor fix ([#572](https://github.com/openfoodfacts/openfoodfacts-dart/issues/572)) ([24ec991](https://github.com/openfoodfacts/openfoodfacts-dart/commit/24ec991f29962af05aa1fe4313cd6648da7d8d84))
* KP panel groups sometimes have null title ([#576](https://github.com/openfoodfacts/openfoodfacts-dart/issues/576)) ([bf66f28](https://github.com/openfoodfacts/openfoodfacts-dart/commit/bf66f285856546329353547422bd96aaa1ac163a))
* make GitHub Projects more resilient ([#558](https://github.com/openfoodfacts/openfoodfacts-dart/issues/558)) ([fe319e0](https://github.com/openfoodfacts/openfoodfacts-dart/commit/fe319e09f1d5866685681d965b249d2a6d1ffc8d))

## [1.25.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.24.0...v1.25.0) (2022-09-23)


### Features

* [#560](https://github.com/openfoodfacts/openfoodfacts-dart/issues/560) - optionally adding user credentials for POST requests ([#561](https://github.com/openfoodfacts/openfoodfacts-dart/issues/561)) ([d5cd14c](https://github.com/openfoodfacts/openfoodfacts-dart/commit/d5cd14cf3ee710f9045110c34e1ce1180bdddb8e))
* add funding links ([#547](https://github.com/openfoodfacts/openfoodfacts-dart/issues/547)) ([e52018a](https://github.com/openfoodfacts/openfoodfacts-dart/commit/e52018a39ef026fe62f76e44905693ada416addf))


### Bug Fixes

* imageHelper - minor fix about Windows; deprecated methods ([#545](https://github.com/openfoodfacts/openfoodfacts-dart/issues/545)) ([eb0ac81](https://github.com/openfoodfacts/openfoodfacts-dart/commit/eb0ac81e65b285f88854d44ee6eaa3f5367b0776))
* integration tests around "getTaxonomy" ([#563](https://github.com/openfoodfacts/openfoodfacts-dart/issues/563)) ([a826add](https://github.com/openfoodfacts/openfoodfacts-dart/commit/a826add65c6b993f748b2874ef501a5efc900497))

## [1.24.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.23.0...v1.24.0) (2022-08-15)


### Features

* [#516](https://github.com/openfoodfacts/openfoodfacts-dart/issues/516) - API v2 for multi barcode search ([#533](https://github.com/openfoodfacts/openfoodfacts-dart/issues/533)) ([2961310](https://github.com/openfoodfacts/openfoodfacts-dart/commit/296131080fdf8ef2087463bc00ec86c1d27a60e3))
* [#517](https://github.com/openfoodfacts/openfoodfacts-dart/issues/517) - added ECOSCORE and NUTRISCORE sort-by options ([#522](https://github.com/openfoodfacts/openfoodfacts-dart/issues/522)) ([a39ba24](https://github.com/openfoodfacts/openfoodfacts-dart/commit/a39ba24b6a9daac6e36669b559891a536fcd27bf))
* [#524](https://github.com/openfoodfacts/openfoodfacts-dart/issues/524) - added ingredients analysis tags (vegan, vegetarian, palm oil free) ([#525](https://github.com/openfoodfacts/openfoodfacts-dart/issues/525)) ([645d903](https://github.com/openfoodfacts/openfoodfacts-dart/commit/645d9036b8619dd3c4d0f3f95b315d6bc1bc886d))
* [#526](https://github.com/openfoodfacts/openfoodfacts-dart/issues/526) - new AllergensParameter search filter ([#527](https://github.com/openfoodfacts/openfoodfacts-dart/issues/527)) ([3872351](https://github.com/openfoodfacts/openfoodfacts-dart/commit/387235177fd4007b8d6bc7bb644060bbc9634032))
* [#531](https://github.com/openfoodfacts/openfoodfacts-dart/issues/531) - new StatesTagsParameter search filter ([#532](https://github.com/openfoodfacts/openfoodfacts-dart/issues/532)) ([0fcd95d](https://github.com/openfoodfacts/openfoodfacts-dart/commit/0fcd95d826251f4a8121d6ba0fb286770b8e2395))
* new "Barcodes" parameter; deprecated configurations ([#538](https://github.com/openfoodfacts/openfoodfacts-dart/issues/538)) ([582775b](https://github.com/openfoodfacts/openfoodfacts-dart/commit/582775b77cd3a11c80a663b54e7bf8032178bde8))
* new field Product.novaGroup ([#540](https://github.com/openfoodfacts/openfoodfacts-dart/issues/540)) ([325c1e5](https://github.com/openfoodfacts/openfoodfacts-dart/commit/325c1e5b17dcc4b8d704964f36f346857213fdaa))


### Bug Fixes

* login ([#544](https://github.com/openfoodfacts/openfoodfacts-dart/issues/544)) ([1cd6feb](https://github.com/openfoodfacts/openfoodfacts-dart/commit/1cd6feb9fdd388f003215e5741690ccbc7afef7b))

## [1.23.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.22.0...v1.23.0) (2022-07-15)


### Features

* Improvements for Sign up errors ([#511](https://github.com/openfoodfacts/openfoodfacts-dart/issues/511)) ([ebc5ff5](https://github.com/openfoodfacts/openfoodfacts-dart/commit/ebc5ff50ba13b5151adac1bf1be7148b641898e5))


### Bug Fixes

* Removed over a year old deprecated methods/parameters ([#512](https://github.com/openfoodfacts/openfoodfacts-dart/issues/512)) ([e6108dc](https://github.com/openfoodfacts/openfoodfacts-dart/commit/e6108dc145d92af5a4b3ac3a4085047335d8e425))

## [1.22.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.21.0...v1.22.0) (2022-07-10)


### Features

* added "origins" field to product ([#509](https://github.com/openfoodfacts/openfoodfacts-dart/issues/509)) ([4b62004](https://github.com/openfoodfacts/openfoodfacts-dart/commit/4b62004068b56a2ed124b7763e0b205185af50c3))


### Bug Fixes

* toBeCompleted - additional tests regarding the retrieved state tags ([#508](https://github.com/openfoodfacts/openfoodfacts-dart/issues/508)) ([ae1b8bc](https://github.com/openfoodfacts/openfoodfacts-dart/commit/ae1b8bc359fbaf6cd3e7ff44796a95c79d5245ec))

## [1.21.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.20.0...v1.21.0) (2022-07-06)


### Features

* [#503](https://github.com/openfoodfacts/openfoodfacts-dart/issues/503) - added the "all to-be-completed products" configuration ([#504](https://github.com/openfoodfacts/openfoodfacts-dart/issues/504)) ([b7c16ed](https://github.com/openfoodfacts/openfoodfacts-dart/commit/b7c16ed6e7c8167552bc6753bdce3882c3e53507))


### Bug Fixes

* toBeCompleted - fixed uri and parameters for to be completed and user queries ([#506](https://github.com/openfoodfacts/openfoodfacts-dart/issues/506)) ([67e2137](https://github.com/openfoodfacts/openfoodfacts-dart/commit/67e2137a934f3cdf65046ebdaa6ae5ca98791827))

## [1.20.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.19.0...v1.20.0) (2022-06-29)


### Features

* [#465](https://github.com/openfoodfacts/openfoodfacts-dart/issues/465) - new "limit" parameter for autocomplete suggestions ([#498](https://github.com/openfoodfacts/openfoodfacts-dart/issues/498)) ([4fd1f75](https://github.com/openfoodfacts/openfoodfacts-dart/commit/4fd1f75bb75114aea3e26d67fb41c8e4ad0575da))
* [#488](https://github.com/openfoodfacts/openfoodfacts-dart/issues/488) - new user-related queries ([#499](https://github.com/openfoodfacts/openfoodfacts-dart/issues/499)) ([1ee5184](https://github.com/openfoodfacts/openfoodfacts-dart/commit/1ee51841c9dc640809cb8be09c47ee0bd602276a))
* [#494](https://github.com/openfoodfacts/openfoodfacts-dart/issues/494) - added OCR for packaging ([#497](https://github.com/openfoodfacts/openfoodfacts-dart/issues/497)) ([4c14abb](https://github.com/openfoodfacts/openfoodfacts-dart/commit/4c14abbbb2453e057453dcd60a761728b7addb1a))
* [#495](https://github.com/openfoodfacts/openfoodfacts-dart/issues/495) - new "action" element for knowledge panels ([#496](https://github.com/openfoodfacts/openfoodfacts-dart/issues/496)) ([317bee4](https://github.com/openfoodfacts/openfoodfacts-dart/commit/317bee49cf2e5915f3347f942b8e5514cbd832ea))

## [1.19.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.18.2...v1.19.0) (2022-06-22)


### Features

* [#481](https://github.com/openfoodfacts/openfoodfacts-dart/issues/481) - added product fields embCodes and manufacturingPlaces ([#490](https://github.com/openfoodfacts/openfoodfacts-dart/issues/490)) ([a30e7a5](https://github.com/openfoodfacts/openfoodfacts-dart/commit/a30e7a55074a26a1a28ecc07b59284c4138369fa))
* saveProduct with language and country ([#491](https://github.com/openfoodfacts/openfoodfacts-dart/issues/491)) ([6e7d60e](https://github.com/openfoodfacts/openfoodfacts-dart/commit/6e7d60eb5eee08937ebbe91d18702f3e2a90e984))

## [1.18.2](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.18.1...v1.18.2) (2022-06-17)


### Bug Fixes

* [#482](https://github.com/openfoodfacts/openfoodfacts-dart/issues/482) add user agent parameters ([#484](https://github.com/openfoodfacts/openfoodfacts-dart/issues/484)) ([61d3ef7](https://github.com/openfoodfacts/openfoodfacts-dart/commit/61d3ef7f307c4ff7d2edb1e84926a9700274377a))

## [1.18.1](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.18.0...v1.18.1) (2022-06-07)


### Bug Fixes

* [#477](https://github.com/openfoodfacts/openfoodfacts-dart/issues/477) - title is now optional in knowledge panel element ([#479](https://github.com/openfoodfacts/openfoodfacts-dart/issues/479)) ([4e7ffb2](https://github.com/openfoodfacts/openfoodfacts-dart/commit/4e7ffb2f4fca53b64c43f2c55f32895b6f068d30))

## [1.18.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.17.1...v1.18.0) (2022-06-03)


### Features

* new product field comparedToCategory ([#474](https://github.com/openfoodfacts/openfoodfacts-dart/issues/474)) ([1d59448](https://github.com/openfoodfacts/openfoodfacts-dart/commit/1d594488784692f8a330770e208b8dc75d08fab6))

### [1.17.1](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.17.0...v1.17.1) (2022-05-26)


### Bug Fixes

* fix: Server not recognizing user additions ([#472](https://github.com/openfoodfacts/openfoodfacts-dart/issues/472)) ([52473d7](https://github.com/openfoodfacts/openfoodfacts-dart/commit/52473d7b673c5d5a7d1964fde0336ae270120c22))

## [1.17.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.16.0...v1.17.0) (2022-05-20)


### Features

* [#466](https://github.com/openfoodfacts/openfoodfacts-dart/issues/466) - matched product v2 ([#467](https://github.com/openfoodfacts/openfoodfacts-dart/issues/467)) ([4ec6ee4](https://github.com/openfoodfacts/openfoodfacts-dart/commit/4ec6ee4dc0aeb1c2b96764fbbe518ddfb94cf491))

## [1.16.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.15.0...v1.16.0) (2022-04-23)


### Features

* Expose to Attribute related Knowledge-panel panelID ([#456](https://github.com/openfoodfacts/openfoodfacts-dart/issues/456)) ([f49a94c](https://github.com/openfoodfacts/openfoodfacts-dart/commit/f49a94c3c495c13c30f0eddce4260915bae1380c))

## [1.15.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.14.0...v1.15.0) (2022-04-19)


### Features

* Barcodes validation for EAN8 & EAN13 ([#444](https://github.com/openfoodfacts/openfoodfacts-dart/issues/444)) ([0d3ac02](https://github.com/openfoodfacts/openfoodfacts-dart/commit/0d3ac02a1c38a0f46f78ed4facd20a93ac70bf80))
* README.md with a list of known apps using the SDK ([#435](https://github.com/openfoodfacts/openfoodfacts-dart/issues/435)) ([c25dece](https://github.com/openfoodfacts/openfoodfacts-dart/commit/c25dece238e2cfdb36cba54b998ac3da259297f3))
* Support for Product - No nutrition data field ([#423](https://github.com/openfoodfacts/openfoodfacts-dart/issues/423)) ([c6ace40](https://github.com/openfoodfacts/openfoodfacts-dart/commit/c6ace40ebd216ce5029c41831ac8dde3dad38777))
* Username max length ([#442](https://github.com/openfoodfacts/openfoodfacts-dart/issues/442)) ([14eaec0](https://github.com/openfoodfacts/openfoodfacts-dart/commit/14eaec0f5fa7799095cdb749a845f7f17b897e23))


### Bug Fixes

* [#241](https://github.com/openfoodfacts/openfoodfacts-dart/issues/241) Added "energy-kj" ([#418](https://github.com/openfoodfacts/openfoodfacts-dart/issues/418)) ([3f55bfa](https://github.com/openfoodfacts/openfoodfacts-dart/commit/3f55bfaf9a80274c2ba3845f4b3c1ea7d6c31dde))
* [#349](https://github.com/openfoodfacts/openfoodfacts-dart/issues/349) - removed irrelevant "create event" classes and methods ([#424](https://github.com/openfoodfacts/openfoodfacts-dart/issues/424)) ([242c944](https://github.com/openfoodfacts/openfoodfacts-dart/commit/242c94443971fd00bfea8488b72edb139be6d7ce))
* [#414](https://github.com/openfoodfacts/openfoodfacts-dart/issues/414) -  changed get request to post ([#415](https://github.com/openfoodfacts/openfoodfacts-dart/issues/415)) ([e478837](https://github.com/openfoodfacts/openfoodfacts-dart/commit/e4788373a3c41d0b1e6278f53f14f750250f34a4))
* [#447](https://github.com/openfoodfacts/openfoodfacts-dart/issues/447) - new class "PageNumber" replacing  ambiguous "Page" parameter ([#449](https://github.com/openfoodfacts/openfoodfacts-dart/issues/449)) ([584dbcc](https://github.com/openfoodfacts/openfoodfacts-dart/commit/584dbcc34d52d49c5652b3ddec7a163b0811466d))
* actually upload an image on a random product ([#419](https://github.com/openfoodfacts/openfoodfacts-dart/issues/419)) ([bad6238](https://github.com/openfoodfacts/openfoodfacts-dart/commit/bad62386f39a991f6e269e3842dc8e089eaa0aec))
* coordinates_image_size is no subtype of String ([#443](https://github.com/openfoodfacts/openfoodfacts-dart/issues/443)) ([9a66b95](https://github.com/openfoodfacts/openfoodfacts-dart/commit/9a66b95ed3ba3c98bdf4bd01ce035949a0cba9d5))
* getProductRaw tests ([#428](https://github.com/openfoodfacts/openfoodfacts-dart/issues/428)) ([e92a169](https://github.com/openfoodfacts/openfoodfacts-dart/commit/e92a169e10c8c01efa46c0cf36b3debdd20afb1b))
* Removed deprecated Product field imgSmallUrl ([#448](https://github.com/openfoodfacts/openfoodfacts-dart/issues/448)) ([8bb9d97](https://github.com/openfoodfacts/openfoodfacts-dart/commit/8bb9d9765a9c28d70be32625a0ef2a10d74d9632))
* send user credentials in POST requests, fixes [#420](https://github.com/openfoodfacts/openfoodfacts-dart/issues/420) ([#421](https://github.com/openfoodfacts/openfoodfacts-dart/issues/421)) ([0be7396](https://github.com/openfoodfacts/openfoodfacts-dart/commit/0be7396510a2b70cc2a15dae0429cfef030d807f))

## [1.14.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.13.0...v1.14.0) (2022-03-15)


### Features

* [#410](https://github.com/openfoodfacts/openfoodfacts-dart/issues/410) - refactored TaxonomyCountry with simplified fields ([#412](https://github.com/openfoodfacts/openfoodfacts-dart/issues/412)) ([dc77db3](https://github.com/openfoodfacts/openfoodfacts-dart/commit/dc77db313af4fa93e21aa4edc7ed7181a4e15e3b))
* Support for source fields in the Knowledge panel API ([#409](https://github.com/openfoodfacts/openfoodfacts-dart/issues/409)) ([6a065fd](https://github.com/openfoodfacts/openfoodfacts-dart/commit/6a065fdbd1834239758c4548566bc105a8034810))


### Bug Fixes

* [#407](https://github.com/openfoodfacts/openfoodfacts-dart/issues/407) - getProductList now works with unlimited number of barcodes ([#413](https://github.com/openfoodfacts/openfoodfacts-dart/issues/413)) ([fd7ddbc](https://github.com/openfoodfacts/openfoodfacts-dart/commit/fd7ddbc99e5517c383d02dd45764f655bf8c95fa))
* [#410](https://github.com/openfoodfacts/openfoodfacts-dart/issues/410) - removed failing tests about TaxonomyCountry ([#411](https://github.com/openfoodfacts/openfoodfacts-dart/issues/411)) ([25f7a4b](https://github.com/openfoodfacts/openfoodfacts-dart/commit/25f7a4bbfc176028965de75f1ba255cd130b2a4f))
* changelog order ([#405](https://github.com/openfoodfacts/openfoodfacts-dart/issues/405)) ([ca4669c](https://github.com/openfoodfacts/openfoodfacts-dart/commit/ca4669cb801621cb05e840ac6f0671d8a2b3418d))

## [1.13.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.12.0...v1.13.0) (2022-03-04)


### Features

* [#349](https://github.com/openfoodfacts/openfoodfacts-dart/issues/349) - added support for Events API ([#386](https://github.com/openfoodfacts/openfoodfacts-dart/issues/386)) ([ea79ad0](https://github.com/openfoodfacts/openfoodfacts-dart/commit/ea79ad0f3283c50ba54e1767bcece5761c57f939))
* [#379](https://github.com/openfoodfacts/openfoodfacts-dart/issues/379) - added packaging_text_XX ([#380](https://github.com/openfoodfacts/openfoodfacts-dart/issues/380)) ([cf492c5](https://github.com/openfoodfacts/openfoodfacts-dart/commit/cf492c54275424c184457884e951289512de3591))
* [#382](https://github.com/openfoodfacts/openfoodfacts-dart/issues/382) - added a "packaging" tag type ([#383](https://github.com/openfoodfacts/openfoodfacts-dart/issues/383)) ([4479956](https://github.com/openfoodfacts/openfoodfacts-dart/commit/4479956ddf9c1ab97ef5214562a162dd7138a6ac))
* [#394](https://github.com/openfoodfacts/openfoodfacts-dart/issues/394) - additional "root" and "all" configurations for taxonomies ([#396](https://github.com/openfoodfacts/openfoodfacts-dart/issues/396)) ([4686ddb](https://github.com/openfoodfacts/openfoodfacts-dart/commit/4686ddbfffe4f063a2e259718386f689471e09dd))
* [#401](https://github.com/openfoodfacts/openfoodfacts-dart/issues/401) - added packaging taxonomy ([#402](https://github.com/openfoodfacts/openfoodfacts-dart/issues/402)) ([c7dbebe](https://github.com/openfoodfacts/openfoodfacts-dart/commit/c7dbebec0b16026eae2f646cf36d1f34ea35c9f9))
* added the set of nutrient ids supported by Nutriments. ([#385](https://github.com/openfoodfacts/openfoodfacts-dart/issues/385)) ([bf9f79b](https://github.com/openfoodfacts/openfoodfacts-dart/commit/bf9f79bb12254efb255c9a43c46f6f76c583f32b))


### Bug Fixes

* successful unit tests ([#384](https://github.com/openfoodfacts/openfoodfacts-dart/issues/384)) ([ba2b731](https://github.com/openfoodfacts/openfoodfacts-dart/commit/ba2b7311546400401c6ed8cb6370a2316e4fd690))

## [1.12.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.11.1...v1.12.0) (2022-02-02)


### Features

* [#348](https://github.com/openfoodfacts/openfoodfacts-dart/issues/348) - new methods getTaxonomyTranslationUri and getCrowdinUri ([#372](https://github.com/openfoodfacts/openfoodfacts-dart/issues/372)) ([057e0a3](https://github.com/openfoodfacts/openfoodfacts-dart/commit/057e0a30b6c824722c733c4d63ca63bd8cccc434))
* [#369](https://github.com/openfoodfacts/openfoodfacts-dart/issues/369) - more flexibility for product query version ([#374](https://github.com/openfoodfacts/openfoodfacts-dart/issues/374)) ([51fdebc](https://github.com/openfoodfacts/openfoodfacts-dart/commit/51fdebcc46b0fea4bba69cef50817da9b0ef970f))
* [#370](https://github.com/openfoodfacts/openfoodfacts-dart/issues/370) - added "uuid" to configuration ([#378](https://github.com/openfoodfacts/openfoodfacts-dart/issues/378)) ([2be52e0](https://github.com/openfoodfacts/openfoodfacts-dart/commit/2be52e064c42c460ca453461e1ebdaece5b58177))
* [#370](https://github.com/openfoodfacts/openfoodfacts-dart/issues/370) - added app_name and app_version to http queries (as parameters) ([#376](https://github.com/openfoodfacts/openfoodfacts-dart/issues/376)) ([d4c6ef9](https://github.com/openfoodfacts/openfoodfacts-dart/commit/d4c6ef9f46eb8cf51e66d70f2b5838b8b8a8e12b))
* new method getProductString, api V0 and V2, new product and ingredient fields ([#371](https://github.com/openfoodfacts/openfoodfacts-dart/issues/371)) ([82547f6](https://github.com/openfoodfacts/openfoodfacts-dart/commit/82547f63a3c4e59cd6f30c1c018cf5c8d13d0b45))

### [1.11.1](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.11.0...v1.11.1) (2022-01-16)


### Bug Fixes

* Rename enum so it doesn't conflict with Size class from geometry.dart ([#366](https://github.com/openfoodfacts/openfoodfacts-dart/issues/366)) ([527b2e7](https://github.com/openfoodfacts/openfoodfacts-dart/commit/527b2e7ea484839ccfc9bb6ffc812b3d966e0924))

## [1.11.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.10.0...v1.11.0) (2022-01-15)


### Features

* KP: Parse Size from server response ([#364](https://github.com/openfoodfacts/openfoodfacts-dart/issues/364)) ([3d402b7](https://github.com/openfoodfacts/openfoodfacts-dart/commit/3d402b7d93e310ae8b31dd18b02b98db695dc9a1))

## [1.10.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.9.1...v1.10.0) (2022-01-13)


### Features

* new method "getOrderedNutrientsJsonString" ([#362](https://github.com/openfoodfacts/openfoodfacts-dart/issues/362)) ([516ccfa](https://github.com/openfoodfacts/openfoodfacts-dart/commit/516ccfa40063aa4d15d1e032438ea1073c945de6))

### [1.9.1](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.9.0...v1.9.1) (2022-01-08)


### Bug Fixes

* [#357](https://github.com/openfoodfacts/openfoodfacts-dart/issues/357) - all `Unit`s are now correctly saved ([#358](https://github.com/openfoodfacts/openfoodfacts-dart/issues/358)) ([9eb2872](https://github.com/openfoodfacts/openfoodfacts-dart/commit/9eb2872b0754c193b0c07f66f2da0331e4ffc23b))


## [1.9.0](https://github.com/openfoodfacts/openfoodfacts-dart/compare/v1.8.1...v1.9.0) (2022-01-07)


### Features

* [#350](https://github.com/openfoodfacts/openfoodfacts-dart/issues/350) - new method getProductFreshness ([#351](https://github.com/openfoodfacts/openfoodfacts-dart/issues/351)) ([979c6af](https://github.com/openfoodfacts/openfoodfacts-dart/commit/979c6afca50aecfe58d0094f9873926dd0ce1fde))


### [1.8.1](https://www.github.com/openfoodfacts/openfoodfacts-dart/compare/v1.8.0...v1.8.1) (2021-12-28)


### Bug Fixes

* Lowercased country code ([#343](https://www.github.com/openfoodfacts/openfoodfacts-dart/issues/343)) ([bdf6451](https://www.github.com/openfoodfacts/openfoodfacts-dart/commit/bdf645197a81e40c357bd126e09986d195f96e05))


## [1.8.0](https://www.github.com/openfoodfacts/openfoodfacts-dart/compare/v1.7.0...v1.8.0) (2021-12-20)


### Features

* Initial support for Folksonomy Engine (Beta) ([#332](https://www.github.com/openfoodfacts/openfoodfacts-dart/issues/332)) ([f7b254e](https://www.github.com/openfoodfacts/openfoodfacts-dart/commit/f7b254e80a339c37ce85a1ad7d9f8bc9978be9d8))
* Added globalUser to OpenFoodAPIConfiguration ([#329](https://www.github.com/openfoodfacts/openfoodfacts-dart/issues/329)) ([e246d9e](https://www.github.com/openfoodfacts/openfoodfacts-dart/commit/e246d9ea34bc271bd0f6a5a507b3b44c4e492cc1))


### Bug Fixes

* Added missing product fields to ProductField enum ([#331](https://www.github.com/openfoodfacts/openfoodfacts-dart/issues/331)) ([4bbd66c](https://www.github.com/openfoodfacts/openfoodfacts-dart/commit/4bbd66c4d5b1b6e9be460029598125e0e519e2f1))
* Don't pass country code if it's null ([#324](https://www.github.com/openfoodfacts/openfoodfacts-dart/issues/324)) ([5f9447c](https://www.github.com/openfoodfacts/openfoodfacts-dart/commit/5f9447c474e1a8a5ea9dc18233b2df8374c7bd6c))

## [1.7.0](https://www.github.com/openfoodfacts/openfoodfacts-dart/compare/v1.6.0...v1.7.0) (2021-12-15)


### Features

* [#306](https://www.github.com/openfoodfacts/openfoodfacts-dart/issues/306) - unselect product image, added "user" parameter to WRITE methods ([#319](https://www.github.com/openfoodfacts/openfoodfacts-dart/issues/319)) ([1c82e33](https://www.github.com/openfoodfacts/openfoodfacts-dart/commit/1c82e33a313afd3c4908cf95f96d58f7f738ca1e))



## [1.6.0](https://www.github.com/openfoodfacts/openfoodfacts-dart/compare/v1.5.0...v1.6.0) (2021-12-14)


### Features

* [#307](https://www.github.com/openfoodfacts/openfoodfacts-dart/issues/307) - added 21 enum values for advanced search parameters ([#313](https://www.github.com/openfoodfacts/openfoodfacts-dart/issues/313)) ([55f3fa5](https://www.github.com/openfoodfacts/openfoodfacts-dart/commit/55f3fa583a535ec842db87067019ed2933f75a78))
* Allow to get OpenFoodFactsCountry from countryCode ([#314](https://www.github.com/openfoodfacts/openfoodfacts-dart/issues/314)) ([8b6c9bc](https://www.github.com/openfoodfacts/openfoodfacts-dart/commit/8b6c9bc956b716fea16ffc198f62421973665caf))


### Bug Fixes

* Parsing of Grade Json field ([#311](https://www.github.com/openfoodfacts/openfoodfacts-dart/issues/311)) ([2da4d27](https://www.github.com/openfoodfacts/openfoodfacts-dart/commit/2da4d276d5e94d3a1d92a35105d8d1c4a287709c))

## [1.5.0](https://www.github.com/openfoodfacts/openfoodfacts-dart/compare/v1.4.0...v1.5.0) (2021-12-09)

### Features

* [#301](https://www.github.com/openfoodfacts/openfoodfacts-dart/issues/301) - new method getProductUri ([#302](https://www.github.com/openfoodfacts/openfoodfacts-dart/issues/302)) ([85169f0](https://www.github.com/openfoodfacts/openfoodfacts-dart/commit/85169f083ad7bc1c83c67e817de32a942700eb92))
* [#304](https://www.github.com/openfoodfacts/openfoodfacts-dart/issues/304) - new method setProductImageAngle and setProductImageCrop ([#309](https://www.github.com/openfoodfacts/openfoodfacts-dart/issues/309)) ([c69f3f6](https://www.github.com/openfoodfacts/openfoodfacts-dart/commit/c69f3f639f47291a007185c59c89b652bbf52098))


## [1.4.0](https://www.github.com/openfoodfacts/openfoodfacts-dart/compare/v1.3.9...v1.4.0) (2021-11-19)

### Features

* [#233](https://www.github.com/openfoodfacts/openfoodfacts-dart/issues/233) - new class OpenFoodFactsCountry, clearer than "cc" ([#292](https://www.github.com/openfoodfacts/openfoodfacts-dart/issues/292)) ([3dda3f4](https://www.github.com/openfoodfacts/openfoodfacts-dart/commit/3dda3f46e290c71bb6cb23e553163d62ea9159fb))

### [1.3.9](https://www.github.com/openfoodfacts/openfoodfacts-dart/compare/v1.3.8...v1.3.9) (2021-11-17)

### Features

* Add a taxonomy API for labels ([#277](https://github.com/openfoodfacts/openfoodfacts-dart/pull/277)) 
* Add additives, countries, and languages taxonomy APIs ([#278](https://github.com/openfoodfacts/openfoodfacts-dart/pull/278)) 
* Add queries to get the roots from the server ([#287](https://github.com/openfoodfacts/openfoodfacts-dart/pull/287)) 
* Add support for the new "Image Refresh" API ([#289](https://github.com/openfoodfacts/openfoodfacts-dart/pull/289)) 
* Add nutrient order and list ([#272](https://github.com/openfoodfacts/openfoodfacts-dart/pull/272)) 
* Added eco-score and nutri-score categories (ProductImprovement) ([#191](https://github.com/openfoodfacts/openfoodfacts-dart/pull/191)) 

### Bug Fixes

* Update to latest KnowledgePanel API changes  ([#294](https://www.github.com/openfoodfacts/openfoodfacts-dart/issues/294)) ([5163db5](https://www.github.com/openfoodfacts/openfoodfacts-dart/commit/5163db593f89631e922c3c2085809ef60b3a42d9))
* Add additives, countries, and languages taxonomy APIs ([#274](https://github.com/openfoodfacts/openfoodfacts-dart/pull/274)) 
* Allow to send deviceId to InsightAnnotations API and allow anonymous user ([#286](https://github.com/openfoodfacts/openfoodfacts-dart/pull/286))  

## [1.3.8] - 22.10.2021
- More updates to KnowledgePanel APIs
## [1.3.7] - 12.10.2021
- Update KnowledgePanel API to comply to the latest Backend changes.
## [1.3.6] - 10.10.2021
- Fix issue with `Nutriments` JSON conversion related to microgram units
- Support password reset
- Add `page`, `pageSize` and `sortOption` in `ProductListQueryConfiguration`
## [1.3.5] - 26.09.2021
- Improve wrong username/password error messages in `Status`
## [1.3.4] - 24.09.2021
- Add ability to check whether a product attribute is marked as important in user's personal preferences
## [1.3.3] - 16.09.2021
- Add ability to request the `product_name_languages` and `ingredients_text_languages` fields
- Introduce `OpenFoodAPISettings` to improve API configuration support
- Allow user agent to be passed via HTTP header
- Added `getProductImprovements` to the product model
- Add missing `carbohydratesUnit` and `fatUnit` fields in the `Nutriements` class
- Fix alchohol tags in the `Nutriments` class
- Fix write API for nutrient fields
## [1.3.2] - 25.07.2021
- Fixed completely toJson and fromJson for the fields in multiple languages
## [1.3.1] - 22.07.2021
- Fixed toJson and fromJson for the fields in multiple languages
## [1.3.0] - 21.07.2021
- Added explicit parameter WithoutAdditives to replace ContainsAdditives (deprecated)
- Added new InvalidBarcodes class
- Simplified product search tests
- Added several nutrients
- Added ability to request and set multiple translated product fields at once (breaking change)
- Added support for product list queries
- Added PnnsGroup2 filter to ProductSearchQueryConfiguration, deprecated PnnsGroupQueryConfiguration
- Deprecated useless parameters OutputFormat and SearchSimple
- Added new feature to get the Ecoscore description in HTML
- Added comments to several classes and methods

## [1.2.0] - 08.07.2021
- `product_name_de`, `productNameEN`, ... are now deprecated. Use `productNameTranslated` instead
- Added the `agribalyse` field in `EcoscoreData`
- Added support for the `missing_data_warning` field, to inform users that the ecoscore may be improved
- Added support for user management
- Added [dart-doc documentation](https://openfoodfacts.github.io/openfoodfacts-dart/)
- Added suggestion for states, languages, labels, categories and more.

## [1.1.0-beta] - 30.03.2021
- Renamed SendImage imageUrl parameter to imageUri as it is an Uri (breaking change)
- New product preferences and matching classes for personalized search (thanks to monsieurtanuki)
- Added missing values for IngredientsAnalysisTags, and renamed some values to match API names (breaking change)
- Fixed image upload and added PACKAGING image type

## [1.0.2-beta] - 11.03.2021
- Added support for new fields (images URLs, vegan/vegetarian/from palm oil ingredients, categories, labels and packaging)
- Fixed test mode for addProductImage

## [1.0.1-beta] - 08.03.2021
- API method for searching products does not require a user being passed

## [1.0.0-beta] - 07.03.2021
- Migrated SDK to null safety
- Updated test instructions in README.md
- Improved Github Action validation

## [0.3.15+3] - 01.03.2021
- Greatly improved code quality and readability

## [0.3.15+2] - 08.02.2021
- fix additional issue with EcoScoreData JSON generation
- use Github action to test changes
- fix test output (avoid chatty tests)
- add support for OCR ingredients

## [0.3.15+1] - 04.02.2021
- fix issue with images URLs

## [0.3.15] - 04.02.2021
- Refactored tests to use the Open Food Facts test database (thanks to Mohamed Boussaid)
- Added packaging image type
- Allow setting the country code cc field
- Added countries and countries tags to Product (thanks to Mohamed Boussaid)
- Allow anonymous photo upload
- Fixed product JSON generation for Eco-Score data (thanks to Peter Tran-Jørgensen)

## [0.3.14+1] - 07.01.2021
- Refactored Attribute & AttributeGroup
- Removed ProductFields.ECOSCORE_ALPHA as deprecated

## [0.3.14] - 01.01.2021
- Added support for Ecoscore (thanks to Frédéric Julian)

## [0.3.13+2] - 2.12.2020
- nullable product name hotfix

## [0.3.13+1] - 24.11.2020
- product upload hotfix

## [0.3.13] - 20.11.2020
- Extended micronutrients support (thanks to Ilia (Elliot) Tikhomirov)
- product attribute: lastModified

## [0.3.12+2] - 26.10.2020
- Fixed save product. NULL values won't be sent.

## [0.3.12+1] - 27.09.2020
- Fixed image upload

## [0.3.12] - 27.09.2020
- Added AttributeGroups

## [0.3.11+1] - 19.09.2020
- Fixed SearchResult

## [0.3.11] - 19.09.2020
- Added userPreferences
- Product image upload fixed (Thanks to Peter Tran-Jørgensen)

## [0.3.10] - 02.08.2020
- Added energyKcal and energyKcal100g

## [0.3.9] - 30.07.2020
- Added EnvironmentImpactLevels
- Rewrote NutrientLevels

## [0.3.8] - 27.07.2020
- Fixed typos in PnnsGroup2 ids

## [0.3.7] - 17.07.2020
- Added allergens
- Introduced PNNS groups and PnnsGroup2 queries

## [0.3.6] - 12.07.2020
- fixed Json product generation (additives, selectedImages)

## [0.3.5] - 28.06.2020
- fixed servingQuantity issue introduced in 0.3.4

## [0.3.4] - 25.06.2020
- selectedImages toJson implementation
- codebase improvements

## [0.3.3] - 25.06.2020
- ingredient percentage parsing fixed

## [0.3.2] - 19.05.2020
- dart:ui - dependencies removed
- search result decoding and parsing errors fixed

## [0.3.1] - 30.04.2020
- Added documentation form version 0.3.0
- Updated README.md

## [0.3.0] - 30.04.2020
- Support for more than 180 languages
- New query / search principle - _ProductQueryConfiguration_ : 
In order to optimize the queries you can now set the return language and fields list through _ProductQueryConfiguration_ (Default Behaviour)
- _getProductRaw()_ is still available (Old Behaviour)

## [0.2.1] - 14.04.2020
- expose robotoff and helper classes

## [0.2.0] - 13.04.2020
- added robotoff support, new service methods:
  *getProductInsights()*,
  *getRobotoffQuestionsForProduct()*,
  *getRandomRobotoffQuestion()*,
  *postInsightAnnotation()*,
  *getIngredientSpellingCorrection()*,
- added images field
- added documentation.md

## [0.1.16] - 05.03.2020
- added brandsTags to get brands as a list

## [0.1.15] - 24.02.2020
- added serving size and nutriment serving sizes

## [0.1.14] - 25.01.2020
- search products by tags
- search products with / without additives
- search products with keywords

## [0.1.13] - 24.11.2019
- added support for Spanish

## [0.1.12] - 18.11.2019
- nutrient levels added

## [0.1.11] - 9.10.2019
- additives management implemented
- added Nutriscore to product
- bugfix: ingredientText language dependent

## [0.1.10] - 5.10.2019
- nutriments management implemented

## [0.1.9] - 21.09.2019
- get product image by field, size and language

## [0.1.8] - 13.09.2019
- http: 0.12.0

## [0.1.7] - 13.09.2019
- Bugfix: search result page - json parse error fixed (string vs. int)
- json_annotation: 3.0.0
- build_runner: 1.6.9
- json_serializable: 3.2.2

## [0.1.6] - 06.06.2019
- Bugfix: ingredients percent json parse error fixed (string vs. int)

## [0.1.5] - 28.05.2019
- *getProduct()* fixed null-pointer for non existing product. 
- *searchProducts()* english URL now working. (-> world)

## [0.1.4] - 19.05.2019
- *getProduct()* chooses a language dependent host (world, de, ..)
- Bugfix: *getProduct()* won't fail if no images are provided 

## [0.1.3] - 5.05.2019
- *searchProducts()* with language support

## [0.1.2] - 5.05.2019
- Ingredients.dart more type safe (THX to dynamic) 

## [0.1.1] - 5.05.2019
- class SearchResult now visible

## [0.1.0] - 4.05.2019.
- service method *searchProducts()* implemented. 

## [0.0.10] - 28.03.2019
the test package dependency has been moved to flutter_test.

## [0.0.9] - 16.03.2019.
dependency version upgrade to:
- json_annotation: 2.0.0
- build_runner: 1.2.6
- json_serializable: 2.0.2

## [0.0.8] - 16.11.2018.
- getProduct() provides ingredients and images for a given language.
- getProductRaw() provides *all* data fields without preparation.

## [0.0.6] - 27.10.2018.
- set dependency versions as range

## [0.0.5] - 25.10.2018.
- upgrade of http 0.12.0
- upgrade of build_runner 1.0.0

## [0.0.4] - 16.10.2018.
- class *Image* changed to *ProductImage* for a easier namespace resolving.

## [0.0.3] - 12.10.2018.
- model of selected product images changed.

## [0.0.2] - 3.10.2018.

- Service *saveProduct()* can handle to add and to edit a product.
- Added traces to a product

## [0.0.1] - 18.09.2018.

initial version with these API services:
- add a new product
- add a new product image
- get an existing product
