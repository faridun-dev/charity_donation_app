// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sadaqa_app/features/auth/data/models/user_model.dart';
import 'package:sadaqa_app/features/wallet/data/models/wallet_model.dart';

part 'auth_data_model.freezed.dart';
part 'auth_data_model.g.dart';

@freezed
abstract class AuthData with _$AuthData {
  const factory AuthData({
    required UserModel user,
    required WalletModel wallet,
    @JsonKey(name: 'access_token') required String accessToken,
    @JsonKey(name: 'token_type') required String tokenType,
  }) = _AuthData;

  factory AuthData.fromJson(Map<String, dynamic> json) => _$AuthDataFromJson(json);
}
