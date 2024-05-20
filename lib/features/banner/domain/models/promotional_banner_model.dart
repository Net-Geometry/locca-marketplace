class PromotionalBanner {
  String? promotionalBannerUrl;
  String? promotionalBanners3Url;
  String? basicSectionNearby;
  String? basicSectionNearbyStorage;
  String? bottomSectionBanner;
  String? bottomSectionBannerStorage;

  PromotionalBanner({
    this.promotionalBannerUrl,
    this.promotionalBanners3Url,
    this.basicSectionNearby,
    this.basicSectionNearbyStorage,
    this.bottomSectionBanner,
    this.bottomSectionBannerStorage,
  });

  PromotionalBanner.fromJson(Map<String, dynamic> json) {
    promotionalBannerUrl = json['promotional_banner_url'];
    promotionalBanners3Url = json['promotional_banner_s3_url'];
    basicSectionNearby = json['basic_section_nearby'];
    basicSectionNearbyStorage = json['basic_section_nearby_storage'];
    bottomSectionBanner = json['bottom_section_banner'];
    bottomSectionBannerStorage = json['bottom_section_banner_storage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['promotional_banner_url'] = promotionalBannerUrl;
    data['promotional_banner_s3_url'] = promotionalBanners3Url;
    data['basic_section_nearby'] = basicSectionNearby;
    data['basic_section_nearby_storage'] = basicSectionNearbyStorage;
    data['bottom_section_banner'] = bottomSectionBanner;
    data['bottom_section_banner_storage'] = bottomSectionBannerStorage;
    return data;
  }
}