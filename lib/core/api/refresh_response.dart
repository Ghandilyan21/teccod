// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class RefreshResponse {
  final String accessToken;
  final String refreshToken;

  RefreshResponse({required this.accessToken, required this.refreshToken});

  RefreshResponse copyWith({
    int? tournamentID,
    String? accessToken,
    String? refreshToken,
  }) {
    return RefreshResponse(
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': accessToken,
      'refreshToken': refreshToken,
    };
  }

  factory RefreshResponse.fromMap(Map<String, dynamic> map) {
    return RefreshResponse(
      accessToken: map['accessToken'] as String,
      refreshToken: map['refreshToken'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory RefreshResponse.fromJson(String source) =>
      RefreshResponse.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'RefreshResponse(accessToken: $accessToken, refreshToken: $refreshToken)';

  @override
  bool operator ==(covariant RefreshResponse other) {
    if (identical(this, other)) return true;

    return other.accessToken == accessToken &&
        other.refreshToken == refreshToken;
  }

  @override
  int get hashCode => accessToken.hashCode ^ refreshToken.hashCode;
}
