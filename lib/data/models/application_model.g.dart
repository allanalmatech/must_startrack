// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'application_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ApplicationModelAdapter extends TypeAdapter<ApplicationModel> {
  @override
  final int typeId = 4;

  @override
  ApplicationModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ApplicationModel(
      id: fields[0] as String,
      opportunityId: fields[1] as String,
      studentId: fields[2] as String,
      status: fields[3] as String,
      coverLetter: fields[4] as String?,
      resumeUrls: (fields[5] as List).cast<String>(),
      notes: fields[6] as String?,
      matchScore: fields[7] as int?,
      appliedAt: fields[8] as DateTime,
      reviewedAt: fields[9] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, ApplicationModel obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.opportunityId)
      ..writeByte(2)
      ..write(obj.studentId)
      ..writeByte(3)
      ..write(obj.status)
      ..writeByte(4)
      ..write(obj.coverLetter)
      ..writeByte(5)
      ..write(obj.resumeUrls)
      ..writeByte(6)
      ..write(obj.notes)
      ..writeByte(7)
      ..write(obj.matchScore)
      ..writeByte(8)
      ..write(obj.appliedAt)
      ..writeByte(9)
      ..write(obj.reviewedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ApplicationModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
