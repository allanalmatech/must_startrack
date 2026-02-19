import 'package:equatable/equatable.dart';

class StudentProfile extends Equatable {
  final String id;
  final String userId;
  final String firstName;
  final String lastName;
  final String? phoneNumber;
  final String? bio;
  final String? avatarUrl;
  final String? major;
  final String? year;
  final double? gpa;
  final String? location;
  final List<String> interests;
  final List<String> certifications;
  final List<String> languages;
  final String? linkedinUrl;
  final String? githubUrl;
  final String? portfolioUrl;
  final bool isPublic;
  final DateTime createdAt;
  final DateTime updatedAt;

  const StudentProfile({
    required this.id,
    required this.userId,
    required this.firstName,
    required this.lastName,
    this.phoneNumber,
    this.bio,
    this.avatarUrl,
    this.major,
    this.year,
    this.gpa,
    this.location,
    this.interests = const [],
    this.certifications = const [],
    this.languages = const [],
    this.linkedinUrl,
    this.githubUrl,
    this.portfolioUrl,
    this.isPublic = true,
    required this.createdAt,
    required this.updatedAt,
  });

  StudentProfile copyWith({
    String? id,
    String? userId,
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? bio,
    String? avatarUrl,
    String? major,
    String? year,
    double? gpa,
    String? location,
    List<String>? interests,
    List<String>? certifications,
    List<String>? languages,
    String? linkedinUrl,
    String? githubUrl,
    String? portfolioUrl,
    bool? isPublic,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return StudentProfile(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      bio: bio ?? this.bio,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      major: major ?? this.major,
      year: year ?? this.year,
      gpa: gpa ?? this.gpa,
      location: location ?? this.location,
      interests: interests ?? this.interests,
      certifications: certifications ?? this.certifications,
      languages: languages ?? this.languages,
      linkedinUrl: linkedinUrl ?? this.linkedinUrl,
      githubUrl: githubUrl ?? this.githubUrl,
      portfolioUrl: portfolioUrl ?? this.portfolioUrl,
      isPublic: isPublic ?? this.isPublic,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  String get fullName => '$firstName $lastName';

  @override
  List<Object?> get props => [
    id,
    userId,
    firstName,
    lastName,
    phoneNumber,
    bio,
    avatarUrl,
    major,
    year,
    gpa,
    location,
    interests,
    certifications,
    languages,
    linkedinUrl,
    githubUrl,
    portfolioUrl,
    isPublic,
    createdAt,
    updatedAt,
  ];
}
