/// Business configuration model for Finance Advisor Pro
class BusinessConfig {
  final String? country;
  final String? countryCode;
  final String? currency;
  final String? industry;
  final String? companySize;
  final String? businessStage;
  final String? financeRole;
  final String? language;
  final bool isConfigured;

  BusinessConfig({
    this.country,
    this.countryCode,
    this.currency,
    this.industry,
    this.companySize,
    this.businessStage,
    this.financeRole,
    this.language = 'English',
    this.isConfigured = false,
  });

  BusinessConfig copyWith({
    String? country,
    String? countryCode,
    String? currency,
    String? industry,
    String? companySize,
    String? businessStage,
    String? financeRole,
    String? language,
    bool? isConfigured,
  }) {
    return BusinessConfig(
      country: country ?? this.country,
      countryCode: countryCode ?? this.countryCode,
      currency: currency ?? this.currency,
      industry: industry ?? this.industry,
      companySize: companySize ?? this.companySize,
      businessStage: businessStage ?? this.businessStage,
      financeRole: financeRole ?? this.financeRole,
      language: language ?? this.language,
      isConfigured: isConfigured ?? this.isConfigured,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'country': country,
      'countryCode': countryCode,
      'currency': currency,
      'industry': industry,
      'companySize': companySize,
      'businessStage': businessStage,
      'financeRole': financeRole,
      'language': language,
      'isConfigured': isConfigured,
    };
  }

  factory BusinessConfig.fromJson(Map<String, dynamic> json) {
    return BusinessConfig(
      country: json['country'] as String?,
      countryCode: json['countryCode'] as String?,
      currency: json['currency'] as String?,
      industry: json['industry'] as String?,
      companySize: json['companySize'] as String?,
      businessStage: json['businessStage'] as String?,
      financeRole: json['financeRole'] as String?,
      language: json['language'] as String? ?? 'English',
      isConfigured: json['isConfigured'] as bool? ?? false,
    );
  }
}
