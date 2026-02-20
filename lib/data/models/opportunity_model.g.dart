// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'opportunity_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class OpportunityModelAdapter extends TypeAdapter<OpportunityModel> {
  @override
  final int typeId = 3;

  @override
  OpportunityModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return OpportunityModel(
      id: fields[0] as String,
      title: fields[1] as String,
      description: fields[2] as String,
      employerId: fields[3] as String,
      employerName: fields[4] as String?,
      type: fields[5] as String,
      requiredSkills: (fields[6] as List).cast<String>(),
      location: fields[7] as String?,
      isRemote: fields[8] as bool,
      salary: fields[9] as double?,
      salaryType: fields[10] as String?,
      deadline: fields[11] as DateTime?,
      spotsAvailable: fields[12] as int?,
      spotsFilled: fields[13] as int,
      status: fields[14] as String,
      tags: (fields[15] as List).cast<String>(),
      applicationUrl: fields[16] as String?,
      createdAt: fields[17] as DateTime,
      updatedAt: fields[18] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, OpportunityModel obj) {
    writer
      ..writeByte(19)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.employerId)
      ..writeByte(4)
      ..write(obj.employerName)
      ..writeByte(5)
      ..write(obj.type)
      ..writeByte(6)
      ..write(obj.requiredSkills)
      ..writeByte(7)
      ..write(obj.location)
      ..writeByte(8)
      ..write(obj.isRemote)
      ..writeByte(9)
      ..write(obj.salary)
      ..writeByte(10)
      ..write(obj.salaryType)
      ..writeByte(11)
      ..write(obj.deadline)
      ..writeByte(12)
      ..write(obj.spotsAvailable)
      ..writeByte(13)
      ..write(obj.spotsFilled)
      ..writeByte(14)
      ..write(obj.status)
      ..writeByte(15)
      ..write(obj.tags)
      ..writeByte(16)
      ..write(obj.applicationUrl)
      ..writeByte(17)
      ..write(obj.createdAt)
      ..writeByte(18)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OpportunityModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
