class DevelopmentActivityEntity {
  final String id;
  final String category; // Backend, Frontend, Android
  final String title;
  final String description;
  final String status; // Not Started, In Progress, Completed
  final double progress; // 0.0 to 1.0
  final String date; // ISO 8601 format
  final List<String> technologies;
  final String? notes;
  final int? hoursSpent;

  const DevelopmentActivityEntity({
    required this.id,
    required this.category,
    required this.title,
    required this.description,
    required this.status,
    required this.progress,
    required this.date,
    required this.technologies,
    this.notes,
    this.hoursSpent,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DevelopmentActivityEntity &&
        other.id == id &&
        other.category == category &&
        other.title == title &&
        other.description == description &&
        other.status == status &&
        other.progress == progress &&
        other.date == date &&
        _listEquals(other.technologies, technologies) &&
        other.notes == notes &&
        other.hoursSpent == hoursSpent;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      category,
      title,
      description,
      status,
      progress,
      date,
      Object.hashAll(technologies),
      notes,
      hoursSpent,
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
    return 'DevelopmentActivityEntity(id: $id, category: $category, title: $title, description: $description, status: $status, progress: $progress, date: $date, technologies: $technologies, notes: $notes, hoursSpent: $hoursSpent)';
  }

  DevelopmentActivityEntity copyWith({
    String? id,
    String? category,
    String? title,
    String? description,
    String? status,
    double? progress,
    String? date,
    List<String>? technologies,
    String? notes,
    int? hoursSpent,
  }) {
    return DevelopmentActivityEntity(
      id: id ?? this.id,
      category: category ?? this.category,
      title: title ?? this.title,
      description: description ?? this.description,
      status: status ?? this.status,
      progress: progress ?? this.progress,
      date: date ?? this.date,
      technologies: technologies ?? this.technologies,
      notes: notes ?? this.notes,
      hoursSpent: hoursSpent ?? this.hoursSpent,
    );
  }
}
</content>