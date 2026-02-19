import 'package:equatable/equatable.dart';

class Opportunity extends Equatable {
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

  const Opportunity({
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

  Opportunity copyWith({
    String? id,
    String? title,
    String? description,
    String? employerId,
    String? employerName,
    String? type,
    List<String>? requiredSkills,
    String? location,
    bool? isRemote,
    double? salary,
    String? salaryType,
    DateTime? deadline,
    int? spotsAvailable,
    int? spotsFilled,
    String? status,
    List<String>? tags,
    String? applicationUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Opportunity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      employerId: employerId ?? this.employerId,
      employerName: employerName ?? this.employerName,
      type: type ?? this.type,
      requiredSkills: requiredSkills ?? this.requiredSkills,
      location: location ?? this.location,
      isRemote: isRemote ?? this.isRemote,
      salary: salary ?? this.salary,
      salaryType: salaryType ?? this.salaryType,
      deadline: deadline ?? this.deadline,
      spotsAvailable: spotsAvailable ?? this.spotsAvailable,
      spotsFilled: spotsFilled ?? this.spotsFilled,
      status: status ?? this.status,
      tags: tags ?? this.tags,
      applicationUrl: applicationUrl ?? this.applicationUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  bool get isOpen => status == 'open';
  bool get isDeadlinePassed =>
      deadline != null && deadline!.isBefore(DateTime.now());
  int get remainingSpots => (spotsAvailable ?? 0) - spotsFilled;

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    employerId,
    employerName,
    type,
    requiredSkills,
    location,
    isRemote,
    salary,
    salaryType,
    deadline,
    spotsAvailable,
    spotsFilled,
    status,
    tags,
    applicationUrl,
    createdAt,
    updatedAt,
  ];
}
