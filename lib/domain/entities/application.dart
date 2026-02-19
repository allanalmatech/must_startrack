import 'package:equatable/equatable.dart';

class Application extends Equatable {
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

  const Application({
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

  Application copyWith({
    String? id,
    String? opportunityId,
    String? studentId,
    String? status,
    String? coverLetter,
    List<String>? resumeUrls,
    String? notes,
    int? matchScore,
    DateTime? appliedAt,
    DateTime? reviewedAt,
  }) {
    return Application(
      id: id ?? this.id,
      opportunityId: opportunityId ?? this.opportunityId,
      studentId: studentId ?? this.studentId,
      status: status ?? this.status,
      coverLetter: coverLetter ?? this.coverLetter,
      resumeUrls: resumeUrls ?? this.resumeUrls,
      notes: notes ?? this.notes,
      matchScore: matchScore ?? this.matchScore,
      appliedAt: appliedAt ?? this.appliedAt,
      reviewedAt: reviewedAt ?? this.reviewedAt,
    );
  }

  bool get isPending => status == 'pending';
  bool get isAccepted => status == 'accepted';
  bool get isRejected => status == 'rejected';

  @override
  List<Object?> get props => [
    id,
    opportunityId,
    studentId,
    status,
    coverLetter,
    resumeUrls,
    notes,
    matchScore,
    appliedAt,
    reviewedAt,
  ];
}
