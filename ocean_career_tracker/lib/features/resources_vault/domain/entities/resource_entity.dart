class ResourceEntity {
  final String id;
  final String type; // link, template
  final String name; // Resume, LinkedIn, Portfolio, etc.
  final String content;
  final String lastUpdated;

  const ResourceEntity({
    required this.id,
    required this.type,
    required this.name,
    required this.content,
    required this.lastUpdated,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ResourceEntity &&
        other.id == id &&
        other.type == type &&
        other.name == name &&
        other.content == content &&
        other.lastUpdated == lastUpdated;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      type,
      name,
      content,
      lastUpdated,
    );
  }

  @override
  String toString() {
    return 'ResourceEntity(id: $id, type: $type, name: $name, content: $content, lastUpdated: $lastUpdated)';
  }

  ResourceEntity copyWith({
    String? id,
    String? type,
    String? name,
    String? content,
    String? lastUpdated,
  }) {
    return ResourceEntity(
      id: id ?? this.id,
      type: type ?? this.type,
      name: name ?? this.name,
      content: content ?? this.content,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
}