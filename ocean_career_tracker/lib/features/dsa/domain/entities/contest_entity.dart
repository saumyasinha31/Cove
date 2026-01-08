class ContestEntity {
  final String id;
  final String name;
  final String platform;
  final String date;
  final int rank;
  final int ratingChange;
  final int newRating;

  const ContestEntity({
    required this.id,
    required this.name,
    required this.platform,
    required this.date,
    required this.rank,
    required this.ratingChange,
    required this.newRating,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ContestEntity &&
        other.id == id &&
        other.name == name &&
        other.platform == platform &&
        other.date == date &&
        other.rank == rank &&
        other.ratingChange == ratingChange &&
        other.newRating == newRating;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      name,
      platform,
      date,
      rank,
      ratingChange,
      newRating,
    );
  }

  @override
  String toString() {
    return 'ContestEntity(id: $id, name: $name, platform: $platform, date: $date, rank: $rank, ratingChange: $ratingChange, newRating: $newRating)';
  }
}