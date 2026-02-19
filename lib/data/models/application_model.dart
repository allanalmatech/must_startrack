import 'package:hive/hive.dart';
import '../../domain/entities/application.dart';

class ApplicationModel extends HiveObject {
  final String id;
  final String opportunityId;
  final String studentId;
  final String status;
  final String? coverLetter;
  final List<String> resumeUrls;
  final String? notes;
  final int? matchScore;
  final DateTime appliedAt;
  final DateTime? reviewedAt;

  ApplicationModel({
    required this.id,
    required this.opportunityId,
    required this.studentId,
    required this.status,
    this.coverLetter,
    this.resumeUrls = const [],
    this.notes,
    this.matchScore,
    required this.appliedAt,
    this.reviewedAt,
  });

  factory ApplicationModel.fromEntity(Application app) {
    return ApplicationModel(
      id: app.id,
      opportunityId: app.opportunityId,
      studentId: app.studentId,
      status: app.status,
      coverLetter: app.coverLetter,
      resumeUrls: app.resumeUrls,
      notes: app.notes,
      matchScore: app.matchScore,
      appliedAt: app.appliedAt,
      reviewedAt: app.reviewedAt,
    );
  }

  factory ApplicationModel.fromJson(Map<String, dynamic> json) {
    return ApplicationModel(
      id: json['id'] as String,
      opportunityId: json['opportunityId'] as String,
      studentId: json['studentId'] as String,
      status: json['status'] as String,
      coverLetter: json['coverLetter'] as String?,
      resumeUrls: (json['resumeUrls'] as List<dynamic>?)?.cast<String>() ?? [],
      notes: json['notes'] as String?,
      matchScore: json['matchScore'] as int?,
      appliedAt: json['appliedAt'] != null
          ? DateTime.parse(json['appliedAt'] as String)
          : DateTime.now(),
      reviewedAt: json['reviewedAt'] != null
          ? DateTime.parse(json['reviewedAt'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'opportunityId': opportunityId,
      'studentId': studentId,
      'status': status,
      'coverLetter': coverLetter,
      'resumeUrls': resumeUrls,
      'notes': notes,
      'matchScore': matchScore,
      'appliedAt': appliedAt.toIso8601String(),
      'reviewedAt': reviewedAt?.toIso8601String(),
    };
  }

  Application toEntity() {
    return Application(
      id: id,
      opportunityId: opportunityId,
      studentId: studentId,
      status: status,
      coverLetter: coverLetter,
      resumeUrls: resumeUrls,
      notes: notes,
      matchScore: matchScore,
      appliedAt: appliedAt,
      reviewedAt: reviewedAt,
    );
  }
}
