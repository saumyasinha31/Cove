class LearningTopicEntity {
  final String id;
  final String subject; // System Design, OS, CN, DBMS, etc.
  final String topicName;
  final bool completed;
  final String? notes;
  final String? completedDate;

  const LearningTopicEntity({
    required this.id,
    required this.subject,
    required this.topicName,
    required this.completed,
    this.notes,
    this.completedDate,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LearningTopicEntity &&
        other.id == id &&
        other.subject == subject &&
        other.topicName == topicName &&
        other.completed == completed &&
        other.notes == notes &&
        other.completedDate == completedDate;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      subject,
      topicName,
      completed,
      notes,
      completedDate,
    );
  }

  @override
  String toString() {
    return 'LearningTopicEntity(id: $id, subject: $subject, topicName: $topicName, completed: $completed, notes: $notes, completedDate: $completedDate)';
  }

  LearningTopicEntity copyWith({
    String? id,
    String? subject,
    String? topicName,
    bool? completed,
    String? notes,
    String? completedDate,
  }) {
    return LearningTopicEntity(
      id: id ?? this.id,
      subject: subject ?? this.subject,
      topicName: topicName ?? this.topicName,
      completed: completed ?? this.completed,
      notes: notes ?? this.notes,
      completedDate: completedDate ?? this.completedDate,
    );
  }
}