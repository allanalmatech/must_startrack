import 'package:hive/hive.dart';
import '../../domain/entities/opportunity.dart';

class OpportunityModel extends HiveObject {
  final String id;
  final String title;
  final String description;
  final String employerId;
  final String? employerName;
  final String type;
  final List<String> requiredSkills;
  final String? location;
  final bool isRemote;
  final double? salary;
  final String? salaryType;
  final DateTime? deadline;
  final int? spotsAvailable;
  final int spotsFilled;
  final String status;
  final List<String> tags;
  final String? applicationUrl;
  final DateTime createdAt;
  final DateTime updatedAt;

  OpportunityModel({
    required this.id,
    required this.title,
    required this.description,
    required this.employerId,
    this.employerName,
    required this.type,
    this.requiredSkills = const [],
    this.location,
    this.isRemote = false,
    this.salary,
    this.salaryType,
    this.deadline,
    this.spotsAvailable,
    this.spotsFilled = 0,
    this.status = 'open',
    this.tags = const [],
    this.applicationUrl,
    required this.createdAt,
    required this.updatedAt,
  });

  factory OpportunityModel.fromEntity(Opportunity opp) {
    return OpportunityModel(
      id: opp.id,
      title: opp.title,
      description: opp.description,
      employerId: opp.employerId,
      employerName: opp.employerName,
      type: opp.type,
      requiredSkills: opp.requiredSkills,
      location: opp.location,
      isRemote: opp.isRemote,
      salary: opp.salary,
      salaryType: opp.salaryType,
      deadline: opp.deadline,
      spotsAvailable: opp.spotsAvailable,
      spotsFilled: opp.spotsFilled,
      status: opp.status,
      tags: opp.tags,
      applicationUrl: opp.applicationUrl,
      createdAt: opp.createdAt,
      updatedAt: opp.updatedAt,
    );
  }

  factory OpportunityModel.fromJson(Map<String, dynamic> json) {
    return OpportunityModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      employerId: json['employerId'] as String,
      employerName: json['employerName'] as String?,
      type: json['type'] as String,
      requiredSkills:
          (json['requiredSkills'] as List<dynamic>?)?.cast<String>() ?? [],
      location: json['location'] as String?,
      isRemote: json['isRemote'] as bool? ?? false,
      salary: (json['salary'] as num?)?.toDouble(),
      salaryType: json['salaryType'] as String?,
      deadline: json['deadline'] != null
          ? DateTime.parse(json['deadline'] as String)
          : null,
      spotsAvailable: json['spotsAvailable'] as int?,
      spotsFilled: json['spotsFilled'] as int? ?? 0,
      status: json['status'] as String? ?? 'open',
      tags: (json['tags'] as List<dynamic>?)?.cast<String>() ?? [],
      applicationUrl: json['applicationUrl'] as String?,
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
      'title': title,
      'description': description,
      'employerId': employerId,
      'employerName': employerName,
      'type': type,
      'requiredSkills': requiredSkills,
      'location': location,
      'isRemote': isRemote,
      'salary': salary,
      'salaryType': salaryType,
      'deadline': deadline?.toIso8601String(),
      'spotsAvailable': spotsAvailable,
      'spotsFilled': spotsFilled,
      'status': status,
      'tags': tags,
      'applicationUrl': applicationUrl,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  Opportunity toEntity() {
    return Opportunity(
      id: id,
      title: title,
      description: description,
      employerId: employerId,
      employerName: employerName,
      type: type,
      requiredSkills: requiredSkills,
      location: location,
      isRemote: isRemote,
      salary: salary,
      salaryType: salaryType,
      deadline: deadline,
      spotsAvailable: spotsAvailable,
      spotsFilled: spotsFilled,
      status: status,
      tags: tags,
      applicationUrl: applicationUrl,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
