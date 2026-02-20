// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_profile_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class StudentProfileModelAdapter extends TypeAdapter<StudentProfileModel> {
  @override
  final int typeId = 1;

  @override
  StudentProfileModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return StudentProfileModel(
      id: fields[0] as String,
      userId: fields[1] as String,
      firstName: fields[2] as String,
      lastName: fields[3] as String,
      phoneNumber: fields[4] as String?,
      bio: fields[5] as String?,
      avatarUrl: fields[6] as String?,
      major: fields[7] as String?,
      year: fields[8] as String?,
      gpa: fields[9] as double?,
      location: fields[10] as String?,
      interests: (fields[11] as List).cast<String>(),
      certifications: (fields[12] as List).cast<String>(),
      languages: (fields[13] as List).cast<String>(),
      linkedinUrl: fields[14] as String?,
      githubUrl: fields[15] as String?,
      portfolioUrl: fields[16] as String?,
      isPublic: fields[17] as bool,
      createdAt: fields[18] as DateTime,
      updatedAt: fields[19] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, StudentProfileModel obj) {
    writer
      ..writeByte(20)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.userId)
      ..writeByte(2)
      ..write(obj.firstName)
      ..writeByte(3)
      ..write(obj.lastName)
      ..writeByte(4)
      ..write(obj.phoneNumber)
      ..writeByte(5)
      ..write(obj.bio)
      ..writeByte(6)
      ..write(obj.avatarUrl)
      ..writeByte(7)
      ..write(obj.major)
      ..writeByte(8)
      ..write(obj.year)
      ..writeByte(9)
      ..write(obj.gpa)
      ..writeByte(10)
      ..write(obj.location)
      ..writeByte(11)
      ..write(obj.interests)
      ..writeByte(12)
      ..write(obj.certifications)
      ..writeByte(13)
      ..write(obj.languages)
      ..writeByte(14)
      ..write(obj.linkedinUrl)
      ..writeByte(15)
      ..write(obj.githubUrl)
      ..writeByte(16)
      ..write(obj.portfolioUrl)
      ..writeByte(17)
      ..write(obj.isPublic)
      ..writeByte(18)
      ..write(obj.createdAt)
      ..writeByte(19)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StudentProfileModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
