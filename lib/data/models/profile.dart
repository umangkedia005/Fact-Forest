class ChildProfile {
  final String id;
  final String name;
  final String avatarAsset;
  final String ageGroup;
  final int dailyLimitMinutes;
  final List<String> unlockedBadges;
  final int streakDays;

  const ChildProfile({
    required this.id,
    required this.name,
    required this.avatarAsset,
    required this.ageGroup,
    required this.dailyLimitMinutes,
    required this.unlockedBadges,
    required this.streakDays,
  });

  ChildProfile copyWith({
    String? id,
    String? name,
    String? avatarAsset,
    String? ageGroup,
    int? dailyLimitMinutes,
    List<String>? unlockedBadges,
    int? streakDays,
  }) {
    return ChildProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      avatarAsset: avatarAsset ?? this.avatarAsset,
      ageGroup: ageGroup ?? this.ageGroup,
      dailyLimitMinutes: dailyLimitMinutes ?? this.dailyLimitMinutes,
      unlockedBadges: unlockedBadges ?? this.unlockedBadges,
      streakDays: streakDays ?? this.streakDays,
    );
  }
}
