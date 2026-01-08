class RatingHistoryEntity {
  final String platform;
  final List<RatingPoint> history;

  const RatingHistoryEntity({
    required this.platform,
    required this.history,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is RatingHistoryEntity &&
        other.platform == platform &&
        _listEquals(other.history, history);
  }

  @override
  int get hashCode {
    return Object.hash(
      platform,
      Object.hashAll(history),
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
    return 'RatingHistoryEntity(platform: $platform, history: $history)';
  }
}

class RatingPoint {
  final String date;
  final int rating;

  const RatingPoint({
    required this.date,
    required this.rating,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is RatingPoint &&
        other.date == date &&
        other.rating == rating;
  }

  @override
  int get hashCode {
    return Object.hash(date, rating);
  }

  @override
  String toString() {
    return 'RatingPoint(date: $date, rating: $rating)';
  }
}