// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'symptom_entry.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SymptomEntryAdapter extends TypeAdapter<SymptomEntry> {
  @override
  final int typeId = 3;

  @override
  SymptomEntry read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SymptomEntry(
      date: fields[0] as DateTime,
      symptomIndices: (fields[1] as List).cast<int>().toList(),
      energyLevel: fields[2] as int,
      painLevel: fields[3] as int,
      notes: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, SymptomEntry obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.date)
      ..writeByte(1)
      ..write(obj.symptomIndices)
      ..writeByte(2)
      ..write(obj.energyLevel)
      ..writeByte(3)
      ..write(obj.painLevel)
      ..writeByte(4)
      ..write(obj.notes);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SymptomEntryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}