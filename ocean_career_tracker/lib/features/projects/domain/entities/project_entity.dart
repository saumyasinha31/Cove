class ProjectEntity {
  final String id;
  final String name;
  final String description;
  final String status; // Planning, In Progress, Completed, On Hold
  final double progress; // 0.0 to 1.0
  final String startDate;
  final String? endDate;
  final List<String> technologies;
  final String? repositoryUrl;

  const ProjectEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.status,
    required this.progress,
    required this.startDate,
    this.endDate,
    required this.technologies,
    this.repositoryUrl,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProjectEntity &&
        other.id == id &&
        other.name == name &&
        other.description == description &&
        other.status == status &&
        other.progress == progress &&
        other.startDate == startDate &&
        other.endDate == endDate &&
        _listEquals(other.technologies, technologies) &&
        other.repositoryUrl == repositoryUrl;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      name,
      description,
      status,
      progress,
      startDate,
      endDate,
      Object.hashAll(technologies),
      repositoryUrl,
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
    return 'ProjectEntity(id: $id, name: $name, description: $description, status: $status, progress: $progress, startDate: $startDate, endDate: $endDate, technologies: $technologies, repositoryUrl: $repositoryUrl)';
  }

  ProjectEntity copyWith({
    String? id,
    String? name,
    String? description,
    String? status,
    double? progress,
    String? startDate,
    String? endDate,
    List<String>? technologies,
    String? repositoryUrl,
  }) {
    return ProjectEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      status: status ?? this.status,
      progress: progress ?? this.progress,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      technologies: technologies ?? this.technologies,
      repositoryUrl: repositoryUrl ?? this.repositoryUrl,
    );
  }
}