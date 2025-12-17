import 'package:equatable/equatable.dart';

import 'avatar_entity.dart';
import 'enums.dart';

class AvatarFilters extends Equatable {
  final Set<AgeGroup> age;
  final Set<String> gender;
  final Set<String> mood;
  final Set<String> style;
  final Set<String> pose;
  final Set<String> ethnicity;

  const AvatarFilters({
    this.age = const {},
    this.gender = const {},
    this.mood = const {},
    this.style = const {},
    this.pose = const {},
    this.ethnicity = const {},
  });

  bool get isNotEmpty => !isEmpty;

  bool get isEmpty =>
      age.isEmpty &&
      gender.isEmpty &&
      mood.isEmpty &&
      style.isEmpty &&
      pose.isEmpty &&
      ethnicity.isEmpty;

  factory AvatarFilters.extract(List<AvatarEntity> avatars) {
    return avatars.fold(
      const AvatarFilters(),
      (acc, element) => acc.copyWith(
        age: {...acc.age, AgeGroup.fromAge(element.age)},
        gender: {...acc.gender, element.gender},
        mood: {...acc.mood, element.mood},
        style: {...acc.style, element.style},
        pose: {...acc.pose, element.pose},
        ethnicity: {...acc.ethnicity, element.ethnicity},
      ),
    );
  }

  AvatarFilters copyWith({
    Set<AgeGroup>? age,
    Set<String>? gender,
    Set<String>? mood,
    Set<String>? style,
    Set<String>? pose,
    Set<String>? ethnicity,
  }) =>
      AvatarFilters(
        age: age ?? this.age,
        gender: gender ?? this.gender,
        mood: mood ?? this.mood,
        style: style ?? this.style,
        pose: pose ?? this.pose,
        ethnicity: ethnicity ?? this.ethnicity,
      );

  @override
  List<Object?> get props => [age, gender, mood, style, pose, ethnicity];
}
