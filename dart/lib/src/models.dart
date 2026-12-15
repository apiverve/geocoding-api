/// Response models for the Geocoding API.

/// API Response wrapper.
class GeocodingResponse {
  final String status;
  final dynamic error;
  final GeocodingData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  GeocodingResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory GeocodingResponse.fromJson(Map<String, dynamic> json) => GeocodingResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? GeocodingData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Geocoding API.

class GeocodingData {
  String? query;
  String? name;
  String? matchLevel;
  num? confidence;
  num? latitude;
  num? longitude;
  String? placeType;
  String? countryCode;
  String? country;
  String? state;
  String? stateCode;
  String? county;
  String? postcode;
  num? population;
  String? timezone;
  num? matches;
  List<dynamic>? alternates;

  GeocodingData({
    this.query,
    this.name,
    this.matchLevel,
    this.confidence,
    this.latitude,
    this.longitude,
    this.placeType,
    this.countryCode,
    this.country,
    this.state,
    this.stateCode,
    this.county,
    this.postcode,
    this.population,
    this.timezone,
    this.matches,
    this.alternates,
  });

  factory GeocodingData.fromJson(Map<String, dynamic> json) => GeocodingData(
      query: json['query'],
      name: json['name'],
      matchLevel: json['matchLevel'],
      confidence: json['confidence'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      placeType: json['placeType'],
      countryCode: json['countryCode'],
      country: json['country'],
      state: json['state'],
      stateCode: json['stateCode'],
      county: json['county'],
      postcode: json['postcode'],
      population: json['population'],
      timezone: json['timezone'],
      matches: json['matches'],
      alternates: (json['alternates'] as List?)?.cast<dynamic>(),
    );
}

class GeocodingRequest {
  String query;
  String? country;
  String? state;
  int? limit;

  GeocodingRequest({
    required this.query,
    this.country,
    this.state,
    this.limit,
  });

  Map<String, dynamic> toJson() => {
      'query': query,
      if (country != null) 'country': country,
      if (state != null) 'state': state,
      if (limit != null) 'limit': limit,
    };
}
