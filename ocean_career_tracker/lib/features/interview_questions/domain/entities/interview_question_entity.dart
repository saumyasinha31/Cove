class InterviewQuestionEntity {
  final String id;
  final String question;
  final String category; // Technical, Behavioral, System Design
  final String difficulty; // Easy, Medium, Hard
  final bool reviewed;
  final String? answer;
  final String? notes;
  final String dateAdded; // ISO 8601

  const InterviewQuestionEntity({
    required this.id,
    required this.question,
    required this.category,
    required this.difficulty,
    required this.reviewed,
    this.answer,
    this.notes,
    required this.dateAdded,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is InterviewQuestionEntity &&
        other.id == id &&
        other.question == question &&
        other.category == category &&
        other.difficulty == difficulty &&
        other.reviewed == reviewed &&
        other.answer == answer &&
        other.notes == notes &&
        other.dateAdded == dateAdded;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      question,
      category,
      difficulty,
      reviewed,
      answer,
      notes,
      dateAdded,
    );
  }

  InterviewQuestionEntity copyWith({
    String? id,
    String? question,
    String? category,
    String? difficulty,
    bool? reviewed,
    String? answer,
    String? notes,
    String? dateAdded,
  }) {
    return InterviewQuestionEntity(
      id: id ?? this.id,
      question: question ?? this.question,
      category: category ?? this.category,
      difficulty: difficulty ?? this.difficulty,
      reviewed: reviewed ?? this.reviewed,
      answer: answer ?? this.answer,
      notes: notes ?? this.notes,
      dateAdded: dateAdded ?? this.dateAdded,
    );
  }

  @override
  String toString() {
    return 'InterviewQuestionEntity(id: $id, question: $question, category: $category, difficulty: $difficulty, reviewed: $reviewed, answer: $answer, notes: $notes, dateAdded: $dateAdded)';
  }
}