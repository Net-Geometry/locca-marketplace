class EasyParcelCountryModel {
  final String? id;
  final String? name;
  final String? status;
  final String? countryCode;
  final String? createdAt;
  final String? updatedAt;
  final List<TranslationModel>? translations;

  EasyParcelCountryModel({
    this.id,
    this.name,
    this.status,
    this.countryCode,
    this.createdAt,
    this.updatedAt,
    this.translations,
  });

  factory EasyParcelCountryModel.fromJson(Map<String, dynamic> json) {
    return EasyParcelCountryModel(
      id: json['id']?.toString(),
      name: json['name']?.toString(),
      status: json['status']?.toString(),
      countryCode: json['country_code']?.toString(),
      createdAt: json['created_at']?.toString(),
      updatedAt: json['updated_at']?.toString(),
      translations: (json['translations'] as List?)?.map((e) => TranslationModel.fromJson(e)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'status': status,
      'country_code': countryCode,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'translations': translations?.map((e) => e.toJson()).toList(),
    };
  }
}

class EasyParcelStateModel {
  final String? id;
  final String? name;
  final String? stateCode;
  final String? status;
  final String? easyParcelCountryId;
  final String? createdAt;
  final String? updatedAt;
  final List<TranslationModel>? translations;

  EasyParcelStateModel({
    this.id,
    this.name,
    this.stateCode,
    this.status,
    this.easyParcelCountryId,
    this.createdAt,
    this.updatedAt,
    this.translations,
  });

  factory EasyParcelStateModel.fromJson(Map<String, dynamic> json) {
    return EasyParcelStateModel(
      id: json['id']?.toString(),
      name: json['name']?.toString(),
      stateCode: json['state_code']?.toString(),
      status: json['status']?.toString(),
      easyParcelCountryId: json['easy_parcel_country_id']?.toString(),
      createdAt: json['created_at']?.toString(),
      updatedAt: json['updated_at']?.toString(),
      translations: (json['translations'] as List?)?.map((e) => TranslationModel.fromJson(e)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'state_code': stateCode,
      'status': status,
      'easy_parcel_country_id': easyParcelCountryId,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'translations': translations?.map((e) => e.toJson()).toList(),
    };
  }
}

class TranslationModel {
  final String? id;
  final String? translationableType;
  final String? translationableId;
  final String? locale;
  final String? key;
  final String? value;
  final String? createdAt;
  final String? updatedAt;

  TranslationModel({
    this.id,
    this.translationableType,
    this.translationableId,
    this.locale,
    this.key,
    this.value,
    this.createdAt,
    this.updatedAt,
  });

  factory TranslationModel.fromJson(Map<String, dynamic> json) {
    return TranslationModel(
      id: json['id']?.toString(),
      translationableType: json['translationable_type']?.toString(),
      translationableId: json['translationable_id']?.toString(),
      locale: json['locale']?.toString(),
      key: json['key']?.toString(),
      value: json['value']?.toString(),
      createdAt: json['created_at']?.toString(),
      updatedAt: json['updated_at']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'translationable_type': translationableType,
      'translationable_id': translationableId,
      'locale': locale,
      'key': key,
      'value': value,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
