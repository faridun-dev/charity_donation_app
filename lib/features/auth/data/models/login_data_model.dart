import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_data_model.freezed.dart';
part 'login_data_model.g.dart';

@freezed
abstract class Data with _$Data {
  const factory Data({required String accessToken, required String tokenType}) =
      _Data;

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
}
