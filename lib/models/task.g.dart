// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TaskAdapter extends TypeAdapter<Task> {
  @override
  final int typeId = 0;

  @override
  Task read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Task(
      id: fields[0] as String,
      title: fields[1] as String,
      description: fields[2] as String?,
      type: fields[3] as ItemType,
      category: fields[4] as Category,
      groupId: fields[5] as String?,
      difficulty: fields[6] as Difficulty,
      priority: fields[7] as Priority,
      date: fields[8] as DateTime?,
      startTime: fields[9] as DateTime?,
      estimatedDurationMinutes: fields[10] as int,
      completed: fields[11] as bool,
      createdAt: fields[12] as DateTime,
      updatedAt: fields[13] as DateTime,
      procrastinationStreak: fields[14] as int?,
      repeat: fields[15] as RepeatType? ?? RepeatType.none,
      repeatInterval: fields[16] as int? ?? 1,
      repeatWeekdays: (fields[17] as List?)?.cast<int>() ?? [],
    );
  }

  @override
  void write(BinaryWriter writer, Task obj) {
    writer
      ..writeByte(18)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.type)
      ..writeByte(4)
      ..write(obj.category)
      ..writeByte(5)
      ..write(obj.groupId)
      ..writeByte(6)
      ..write(obj.difficulty)
      ..writeByte(7)
      ..write(obj.priority)
      ..writeByte(8)
      ..write(obj.date)
      ..writeByte(9)
      ..write(obj.startTime)
      ..writeByte(10)
      ..write(obj.estimatedDurationMinutes)
      ..writeByte(11)
      ..write(obj.completed)
      ..writeByte(12)
      ..write(obj.createdAt)
      ..writeByte(13)
      ..write(obj.updatedAt)
      ..writeByte(14)
      ..write(obj.procrastinationStreak)
      ..writeByte(15)
      ..write(obj.repeat)
      ..writeByte(16)
      ..write(obj.repeatInterval)
      ..writeByte(17)
      ..write(obj.repeatWeekdays);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TaskAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
