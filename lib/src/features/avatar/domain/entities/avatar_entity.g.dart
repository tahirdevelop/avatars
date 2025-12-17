// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'avatar_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AvatarEntity _$AvatarEntityFromJson(Map<String, dynamic> json) => AvatarEntity(
      id: json['id'] as String,
      age: (json['age'] as num).toInt(),
      name: json['name'] as String,
      mood: json['mood'] as String,
      pose: json['pose'] as String,
      style: json['style'] as String,
      rating: (json['rating'] as num).toInt(),
      gender: json['gender'] as String,
      voiceId: json['voiceId'] as String,
      ethnicity: json['lookName'] as String,
      isActive: json['isActive'] as bool,
      coverUrl: json['coverUrl'] as String,
      provider: json['provider'] as String,
      aiModelId: json['aiModelId'] as String,
      externalId: json['externalId'] as String,
      avatarType: json['avatarType'] as String,
      previewVideoUrl: json['previewVideoUrl'] as String,
    );

Map<String, dynamic> _$AvatarEntityToJson(AvatarEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'age': instance.age,
      'rating': instance.rating,
      'name': instance.name,
      'gender': instance.gender,
      'isActive': instance.isActive,
      'voiceId': instance.voiceId,
      'pose': instance.pose,
      'lookName': instance.ethnicity,
      'coverUrl': instance.coverUrl,
      'mood': instance.mood,
      'aiModelId': instance.aiModelId,
      'style': instance.style,
      'externalId': instance.externalId,
      'avatarType': instance.avatarType,
      'previewVideoUrl': instance.previewVideoUrl,
      'provider': instance.provider,
    };
