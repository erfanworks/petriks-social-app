import 'package:json_annotation/json_annotation.dart';

part 'profile_model.g.dart';

@JsonSerializable()
class ProfileModel {
  final int? id;
  final String? name;
  final String? email;
  final String? phone;
  final String? profileImage;
  final String? bio;

  ProfileModel({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.profileImage,
    this.bio,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileModelToJson(this);
}
