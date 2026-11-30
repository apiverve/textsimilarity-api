/// Response models for the Text Similarity API.

/// API Response wrapper.
class TextsimilarityResponse {
  final String status;
  final dynamic error;
  final TextsimilarityData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  TextsimilarityResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory TextsimilarityResponse.fromJson(Map<String, dynamic> json) => TextsimilarityResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? TextsimilarityData.fromJson(json['data']) : null,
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

/// Response data for the Text Similarity API.

class TextsimilarityData {
  num? similarity;
  num? similarityCaseSensitive;
  num? semanticSimilarity;
  TextsimilarityDataDifference? difference;

  TextsimilarityData({
    this.similarity,
    this.similarityCaseSensitive,
    this.semanticSimilarity,
    this.difference,
  });

  factory TextsimilarityData.fromJson(Map<String, dynamic> json) => TextsimilarityData(
      similarity: json['similarity'],
      similarityCaseSensitive: json['similarityCaseSensitive'],
      semanticSimilarity: json['semanticSimilarity'],
      difference: json['difference'] != null ? TextsimilarityDataDifference.fromJson(json['difference']) : null,
    );
}

class TextsimilarityDataDifference {
  num? count;
  num? percentage;

  TextsimilarityDataDifference({
    this.count,
    this.percentage,
  });

  factory TextsimilarityDataDifference.fromJson(Map<String, dynamic> json) => TextsimilarityDataDifference(
      count: json['count'],
      percentage: json['percentage'],
    );
}

class TextsimilarityRequest {
  String text1;
  String text2;

  TextsimilarityRequest({
    required this.text1,
    required this.text2,
  });

  Map<String, dynamic> toJson() => {
      'text1': text1,
      'text2': text2,
    };
}
