class ProblemEntity {
  final String id;
  final String title;
  final String platform; // LeetCode, Codeforces, CodeChef
  final String difficulty; // Easy, Medium, Hard
  final String date; // ISO 8601
  final List<String> tags;
  final String? notes;

  const ProblemEntity({
    required this.id,
    required this.title,
    required this.platform,
    required this.difficulty,
    required this.date,
    required this.tags,
    this.notes,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProblemEntity &&
        other.id == id &&
        other.title == title &&
        other.platform == platform &&
        other.difficulty == difficulty &&
        other.date == date &&
        _listEquals(other.tags, tags) &&
        other.notes == notes;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      title,
      platform,
      difficulty,
      date,
      Object.hashAll(tags),
      notes,
    );
  }

  bool _listEquals<T>(List<T>? a, List<T>? b) {
    if (a == null) return b == null;
    if (b == null || a.length != b.length) return false;
    for (int index = 0; index < a.length; index += 1) {
      if (a[index] != b[index]) return false;
    }
    return true;
  }

  @override
  String toString() {
    return 'ProblemEntity(id: $id, title: $title, platform: $platform, difficulty: $difficulty, date: $date, tags: $tags, notes: $notes)';
  }
}