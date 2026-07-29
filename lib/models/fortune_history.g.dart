// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fortune_history.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class FortuneHistoryAdapter extends TypeAdapter<FortuneHistory> {
  @override
  final int typeId = 0;

  @override
  FortuneHistory read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return FortuneHistory(
      fortune: fields[0] as String,
      date: fields[1] as DateTime,
      isFavorite: fields[2] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, FortuneHistory obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.fortune)
      ..writeByte(1)
      ..write(obj.date)
      ..writeByte(2)
      ..write(obj.isFavorite);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FortuneHistoryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
