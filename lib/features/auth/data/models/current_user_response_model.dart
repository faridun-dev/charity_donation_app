import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sadaqa_app/features/auth/data/models/user_model.dart';
import 'package:sadaqa_app/features/wallet/data/models/wallet_model.dart';

part 'current_user_response_model.freezed.dart';
part 'current_user_response_model.g.dart';

@freezed
abstract class CurrentUserData with _$CurrentUserData {
  const factory CurrentUserData({required UserModel user, required WalletModel wallet}) = _CurrentUserData;

  factory CurrentUserData.fromJson(Map<String, dynamic> json) => _$CurrentUserDataFromJson(json);
}

@freezed
abstract class CurrentUserResponseModel with _$CurrentUserResponseModel {
  const factory CurrentUserResponseModel({required bool success, required CurrentUserData data}) =
      _CurrentUserResponseModel;

  factory CurrentUserResponseModel.fromJson(Map<String, dynamic> json) => _$CurrentUserResponseModelFromJson(json);
}
