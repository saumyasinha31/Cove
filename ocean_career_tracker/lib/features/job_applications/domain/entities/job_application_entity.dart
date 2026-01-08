class JobApplicationEntity {
  final String id;
  final String company;
  final String position;
  final String status; // Applied, Interview, Offer, Rejected
  final String applicationDate;
  final String? interviewDate;
  final String? notes;

  const JobApplicationEntity({
    required this.id,
    required this.company,
    required this.position,
    required this.status,
    required this.applicationDate,
    this.interviewDate,
    this.notes,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is JobApplicationEntity &&
        other.id == id &&
        other.company == company &&
        other.position == position &&
        other.status == status &&
        other.applicationDate == applicationDate &&
        other.interviewDate == interviewDate &&
        other.notes == notes;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      company,
      position,
      status,
      applicationDate,
      interviewDate,
      notes,
    );
  }

  @override
  String toString() {
    return 'JobApplicationEntity(id: $id, company: $company, position: $position, status: $status, applicationDate: $applicationDate, interviewDate: $interviewDate, notes: $notes)';
  }

  JobApplicationEntity copyWith({
    String? id,
    String? company,
    String? position,
    String? status,
    String? applicationDate,
    String? interviewDate,
    String? notes,
  }) {
    return JobApplicationEntity(
      id: id ?? this.id,
      company: company ?? this.company,
      position: position ?? this.position,
      status: status ?? this.status,
      applicationDate: applicationDate ?? this.applicationDate,
      interviewDate: interviewDate ?? this.interviewDate,
      notes: notes ?? this.notes,
    );
  }
}