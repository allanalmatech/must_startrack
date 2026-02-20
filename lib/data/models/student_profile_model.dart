import 'package:hive/hive.dart';
import '../../domain/entities/student_profile.dart';

part 'student_profile_model.g.dart';

@HiveType(typeId: 1)
class StudentProfileModel extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String userId;
  @HiveField(2)
  final String firstName;
  @HiveField(3)
  final String lastName;
  @HiveField(4)
  final String? phoneNumber;
  @HiveField(5)
  final String? bio;
  @HiveField(6)
  final String? avatarUrl;
  @HiveField(7)
  final String? major;
  @HiveField(8)
  final String? year;
  @HiveField(9)
  final double? gpa;
  @HiveField(10)
  final String? location;
  @HiveField(11)
  final List<String> interests;
  @HiveField(12)
  final List<String> certifications;
  @HiveField(13)
  final List<String> languages;
  @HiveField(14)
  final String? linkedinUrl;
  @HiveField(15)
  final String? githubUrl;
  @HiveField(16)
  final String? portfolioUrl;
  @HiveField(17)
  final bool isPublic;
  @HiveField(18)
  final DateTime createdAt;
  @HiveField(19)
  final DateTime updatedAt;

  StudentProfileModel({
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

  factory StudentProfileModel.fromEntity(StudentProfile profile) {
    return StudentProfileModel(
      id: profile.id,
      userId: profile.userId,
      firstName: profile.firstName,
      lastName: profile.lastName,
      phoneNumber: profile.phoneNumber,
      bio: profile.bio,
      avatarUrl: profile.avatarUrl,
      major: profile.major,
      year: profile.year,
      gpa: profile.gpa,
      location: profile.location,
      interests: profile.interests,
      certifications: profile.certifications,
      languages: profile.languages,
      linkedinUrl: profile.linkedinUrl,
      githubUrl: profile.githubUrl,
      portfolioUrl: profile.portfolioUrl,
      isPublic: profile.isPublic,
      createdAt: profile.createdAt,
      updatedAt: profile.updatedAt,
    );
  }

  factory StudentProfileModel.fromJson(Map<String, dynamic> json) {
    return StudentProfileModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      phoneNumber: json['phoneNumber'] as String?,
      bio: json['bio'] as String?,
      avatarUrl: json['avatarUrl'] as String?,
      major: json['major'] as String?,
      year: json['year'] as String?,
      gpa: (json['gpa'] as num?)?.toDouble(),
      location: json['location'] as String?,
      interests: (json['interests'] as List<dynamic>?)?.cast<String>() ?? [],
      certifications:
          (json['certifications'] as List<dynamic>?)?.cast<String>() ?? [],
      languages: (json['languages'] as List<dynamic>?)?.cast<String>() ?? [],
      linkedinUrl: json['linkedinUrl'] as String?,
      githubUrl: json['githubUrl'] as String?,
      portfolioUrl: json['portfolioUrl'] as String?,
      isPublic: json['isPublic'] as bool? ?? true,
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
      'firstName': firstName,
      'lastName': lastName,
      'phoneNumber': phoneNumber,
      'bio': bio,
      'avatarUrl': avatarUrl,
      'major': major,
      'year': year,
      'gpa': gpa,
      'location': location,
      'interests': interests,
      'certifications': certifications,
      'languages': languages,
      'linkedinUrl': linkedinUrl,
      'githubUrl': githubUrl,
      'portfolioUrl': portfolioUrl,
      'isPublic': isPublic,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  StudentProfile toEntity() {
    return StudentProfile(
      id: id,
      userId: userId,
      firstName: firstName,
      lastName: lastName,
      phoneNumber: phoneNumber,
      bio: bio,
      avatarUrl: avatarUrl,
      major: major,
      year: year,
      gpa: gpa,
      location: location,
      interests: interests,
      certifications: certifications,
      languages: languages,
      linkedinUrl: linkedinUrl,
      githubUrl: githubUrl,
      portfolioUrl: portfolioUrl,
      isPublic: isPublic,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
