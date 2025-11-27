class Team {
  final String id;
  final String name;
  final String description;
  final String color;
  final List<String> memberIds;

  Team({
    required this.id,
    required this.name,
    required this.description,
    required this.color,
    required this.memberIds,
  });

  factory Team.fromJson(Map<String, dynamic> json) {
    return Team(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      color: json['color'],
      memberIds: List<String>.from(json['memberIds']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'color': color,
      'memberIds': memberIds,
    };
  }

  Team copyWith({
    String? id,
    String? name,
    String? description,
    String? color,
    List<String>? memberIds,
  }) {
    return Team(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      color: color ?? this.color,
      memberIds: memberIds ?? this.memberIds,
    );
  }
}