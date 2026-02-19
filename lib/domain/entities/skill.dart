import 'package:equatable/equatable.dart';

class Skill extends Equatable {
  final String id;
  final String userId;
  final String name;
  final String category;
  final int proficiencyLevel;
  final String? description;
  final List<String> endorsements;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Skill({
    required this.id,
    required this.userId,
    required this.name,
    required this.category,
    required this.proficiencyLevel,
    this.description,
    this.endorsements = const [],
    required this.createdAt,
    required this.updatedAt,
  });

  Skill copyWith({
    String? id,
    String? userId,
    String? name,
    String? category,
    int? proficiencyLevel,
    String? description,
    List<String>? endorsements,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Skill(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      category: category ?? this.category,
      proficiencyLevel: proficiencyLevel ?? this.proficiencyLevel,
      description: description ?? this.description,
      endorsements: endorsements ?? this.endorsements,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  String get proficiencyLabel {
    switch (proficiencyLevel) {
      case 1:
        return 'Beginner';
      case 2:
        return 'Intermediate';
      case 3:
        return 'Advanced';
      case 4:
        return 'Expert';
      default:
        return 'Unknown';
    }
  }

  @override
  List<Object?> get props => [
    id,
    userId,
    name,
    category,
    proficiencyLevel,
    description,
    endorsements,
    createdAt,
    updatedAt,
  ];
}
