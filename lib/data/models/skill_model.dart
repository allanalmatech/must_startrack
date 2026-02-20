import 'package:hive/hive.dart';
import '../../domain/entities/skill.dart';

part 'skill_model.g.dart';

@HiveType(typeId: 2)
class SkillModel extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String userId;
  @HiveField(2)
  final String name;
  @HiveField(3)
  final String category;
  @HiveField(4)
  final int proficiencyLevel;
  @HiveField(5)
  final String? description;
  @HiveField(6)
  final List<String> endorsements;
  @HiveField(7)
  final DateTime createdAt;
  @HiveField(8)
  final DateTime updatedAt;

  SkillModel({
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

  factory SkillModel.fromEntity(Skill skill) {
    return SkillModel(
      id: skill.id,
      userId: skill.userId,
      name: skill.name,
      category: skill.category,
      proficiencyLevel: skill.proficiencyLevel,
      description: skill.description,
      endorsements: skill.endorsements,
      createdAt: skill.createdAt,
      updatedAt: skill.updatedAt,
    );
  }

  factory SkillModel.fromJson(Map<String, dynamic> json) {
    return SkillModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      proficiencyLevel: json['proficiencyLevel'] as int,
      description: json['description'] as String?,
      endorsements:
          (json['endorsements'] as List<dynamic>?)?.cast<String>() ?? [],
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'name': name,
      'category': category,
      'proficiencyLevel': proficiencyLevel,
      'description': description,
      'endorsements': endorsements,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  Skill toEntity() {
    return Skill(
      id: id,
      userId: userId,
      name: name,
      category: category,
      proficiencyLevel: proficiencyLevel,
      description: description,
      endorsements: endorsements,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
