import 'package:json_annotation/json_annotation.dart';

part 'avatar_entity.g.dart';

@JsonSerializable()
class AvatarEntity {
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'age')
  final int age;
  @JsonKey(name: 'rating')
  final int rating;
  @JsonKey(name: 'name')
  final String name;
  @JsonKey(name: 'gender')
  final String gender;
  @JsonKey(name: 'isActive')
  final bool isActive;
  @JsonKey(name: 'voiceId')
  final String voiceId;
  @JsonKey(name: 'pose')
  final String pose;
  @JsonKey(name: 'lookName')
  final String ethnicity;
  @JsonKey(name: 'coverUrl')
  final String coverUrl;
  @JsonKey(name: 'mood')
  final String mood;
  @JsonKey(name: 'aiModelId')
  final String aiModelId;
  @JsonKey(name: 'style')
  final String style;
  @JsonKey(name: 'externalId')
  final String externalId;
  @JsonKey(name: 'avatarType')
  final String avatarType;
  @JsonKey(name: 'previewVideoUrl')
  final String previewVideoUrl;
  @JsonKey(name: 'provider')
  final String provider;

  AvatarEntity({
    required this.id,
    required this.age,
    required this.name,
    required this.mood,
    required this.pose,
    required this.style,
    required this.rating,
    required this.gender,
    required this.voiceId,
    required this.ethnicity,
    required this.isActive,
    required this.coverUrl,
    required this.provider,
    required this.aiModelId,
    required this.externalId,
    required this.avatarType,
    required this.previewVideoUrl,
  });

  factory AvatarEntity.fromJson(Map<String, dynamic> json) =>
      _$AvatarEntityFromJson(json);

  Map<String, dynamic> toJson() => _$AvatarEntityToJson(this);
}
