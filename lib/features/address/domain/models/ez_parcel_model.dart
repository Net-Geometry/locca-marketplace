class EasyParcelCountryModel {
  final int id;
  final String name;
  final int status;
  final String countryCode;
  final String createdAt;
  final String updatedAt;
  final List<TranslationModel> translations;

  EasyParcelCountryModel({
    required this.id,
    required this.name,
    required this.status,
    required this.countryCode,
    required this.createdAt,
    required this.updatedAt,
    required this.translations,
  });

  factory EasyParcelCountryModel.fromJson(Map<String, dynamic> json) {
    return EasyParcelCountryModel(
      id: json['id'],
      name: json['name'],
      status: json['status'],
      countryCode: json['country_code'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      translations: (json['translations'] as List).map((e) => TranslationModel.fromJson(e)).toList(),
    );
  }
}

class EasyParcelStateModel {
  final int id;
  final String name;
  final String stateCode;
  final int status;
  final int easyParcelCountryId;
  final String createdAt;
  final String updatedAt;
  final List<TranslationModel> translations;

  EasyParcelStateModel({
    required this.id,
    required this.name,
    required this.stateCode,
    required this.status,
    required this.easyParcelCountryId,
    required this.createdAt,
    required this.updatedAt,
    required this.translations,
  });

  factory EasyParcelStateModel.fromJson(Map<String, dynamic> json) {
    return EasyParcelStateModel(
      id: json['id'],
      name: json['name'],
      stateCode: json['state_code'],
      status: json['status'],
      easyParcelCountryId: json['easy_parcel_country_id'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      translations: (json['translations'] as List).map((e) => TranslationModel.fromJson(e)).toList(),
    );
  }
}

class TranslationModel {
  final int id;
  final String translationableType;
  final int translationableId;
  final String locale;
  final String key;
  final String value;
  final String? createdAt;
  final String? updatedAt;

  TranslationModel({
    required this.id,
    required this.translationableType,
    required this.translationableId,
    required this.locale,
    required this.key,
    required this.value,
    this.createdAt,
    this.updatedAt,
  });

  factory TranslationModel.fromJson(Map<String, dynamic> json) {
    return TranslationModel(
      id: json['id'],
      translationableType: json['translationable_type'],
      translationableId: json['translationable_id'],
      locale: json['locale'],
      key: json['key'],
      value: json['value'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}
