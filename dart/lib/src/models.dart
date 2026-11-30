/// Response models for the Website to PDF API.

/// API Response wrapper.
class WebsitetopdfResponse {
  final String status;
  final dynamic error;
  final WebsitetopdfData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  WebsitetopdfResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory WebsitetopdfResponse.fromJson(Map<String, dynamic> json) => WebsitetopdfResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? WebsitetopdfData.fromJson(json['data']) : null,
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

/// Response data for the Website to PDF API.

class WebsitetopdfData {
  String? marginLeft;
  String? marginRight;
  String? marginTop;
  String? marginBottom;
  bool? landscape;
  String? format;
  num? pageCount;
  String? pdfName;
  num? expires;
  String? url;
  String? downloadURL;

  WebsitetopdfData({
    this.marginLeft,
    this.marginRight,
    this.marginTop,
    this.marginBottom,
    this.landscape,
    this.format,
    this.pageCount,
    this.pdfName,
    this.expires,
    this.url,
    this.downloadURL,
  });

  factory WebsitetopdfData.fromJson(Map<String, dynamic> json) => WebsitetopdfData(
      marginLeft: json['marginLeft'],
      marginRight: json['marginRight'],
      marginTop: json['marginTop'],
      marginBottom: json['marginBottom'],
      landscape: json['landscape'],
      format: json['format'],
      pageCount: json['pageCount'],
      pdfName: json['pdfName'],
      expires: json['expires'],
      url: json['url'],
      downloadURL: json['downloadURL'],
    );
}

class WebsitetopdfRequest {
  num? marginTop;
  num? marginBottom;
  num? marginLeft;
  num? marginRight;
  bool? landscape;
  String url;

  WebsitetopdfRequest({
    this.marginTop,
    this.marginBottom,
    this.marginLeft,
    this.marginRight,
    this.landscape,
    required this.url,
  });

  Map<String, dynamic> toJson() => {
      if (marginTop != null) 'marginTop': marginTop,
      if (marginBottom != null) 'marginBottom': marginBottom,
      if (marginLeft != null) 'marginLeft': marginLeft,
      if (marginRight != null) 'marginRight': marginRight,
      if (landscape != null) 'landscape': landscape,
      'url': url,
    };
}
