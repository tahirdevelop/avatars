enum AgeGroup {
  youngAdult('Young adult', 18, 24),
  adult('Adult', 25, 39),
  middleAdult('Middle-aged adult', 40, 54),
  senior('Older adults', 65, 100);

  final String title;
  final int min;
  final int max;

  const AgeGroup(this.title, this.min, this.max);

  bool matches(int age) {
    if (max != 100) return age >= min && age <= max;
    return age >= min;
  }

  static AgeGroup fromAge(int age) {
    if (age >= youngAdult.min && age <= youngAdult.max) return youngAdult;
    if (age >= adult.min && age <= adult.max) return adult;
    if (age >= middleAdult.min && age <= middleAdult.max) return middleAdult;
    return senior;
  }
}
