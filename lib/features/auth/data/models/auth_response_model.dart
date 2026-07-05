import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sadaqa_app/features/auth/data/models/auth_data_model.dart';

part 'auth_response_model.freezed.dart';
part 'auth_response_model.g.dart';

@freezed
abstract class AuthResponseModel with _$AuthResponseModel {
  const factory AuthResponseModel({required bool success, required String message, required AuthData data}) =
      _AuthResponseModel;

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) => _$AuthResponseModelFromJson(json);
}
