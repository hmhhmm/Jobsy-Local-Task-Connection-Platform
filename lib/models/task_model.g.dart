// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TaskAdapter extends TypeAdapter<Task> {
  @override
  final int typeId = 3;

  @override
  Task read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Task(
      id: fields[0] as String,
      title: fields[1] as String,
      description: fields[2] as String,
      category: fields[3] as String,
      status: fields[4] as TaskStatus,
      userId: fields[5] as String,
      workerId: fields[6] as String?,
      budget: fields[7] as double,
      budgetType: fields[8] as BudgetType,
      location: fields[9] as Location,
      scheduledDate: fields[10] as DateTime,
      createdAt: fields[11] as DateTime,
      updatedAt: fields[12] as DateTime,
      images: (fields[13] as List).cast<String>(),
      requiredSkills: (fields[14] as List).cast<String>(),
      isUrgent: fields[15] as bool,
      isRecurring: fields[16] as bool,
      recurrencePattern: fields[17] as RecurrencePattern?,
      additionalDetails: (fields[18] as Map?)?.cast<String, dynamic>(),
      appliedWorkers: (fields[19] as List).cast<String>(),
      estimatedDuration: fields[20] as double?,
      preferredLanguage: fields[21] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Task obj) {
    writer
      ..writeByte(22)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.category)
      ..writeByte(4)
      ..write(obj.status)
      ..writeByte(5)
      ..write(obj.userId)
      ..writeByte(6)
      ..write(obj.workerId)
      ..writeByte(7)
      ..write(obj.budget)
      ..writeByte(8)
      ..write(obj.budgetType)
      ..writeByte(9)
      ..write(obj.location)
      ..writeByte(10)
      ..write(obj.scheduledDate)
      ..writeByte(11)
      ..write(obj.createdAt)
      ..writeByte(12)
      ..write(obj.updatedAt)
      ..writeByte(13)
      ..write(obj.images)
      ..writeByte(14)
      ..write(obj.requiredSkills)
      ..writeByte(15)
      ..write(obj.isUrgent)
      ..writeByte(16)
      ..write(obj.isRecurring)
      ..writeByte(17)
      ..write(obj.recurrencePattern)
      ..writeByte(18)
      ..write(obj.additionalDetails)
      ..writeByte(19)
      ..write(obj.appliedWorkers)
      ..writeByte(20)
      ..write(obj.estimatedDuration)
      ..writeByte(21)
      ..write(obj.preferredLanguage);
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

class RecurrencePatternAdapter extends TypeAdapter<RecurrencePattern> {
  @override
  final int typeId = 6;

  @override
  RecurrencePattern read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return RecurrencePattern(
      type: fields[0] as RecurrenceType,
      interval: fields[1] as int,
      daysOfWeek: (fields[2] as List?)?.cast<int>(),
      dayOfMonth: fields[3] as int?,
      endDate: fields[4] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, RecurrencePattern obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.type)
      ..writeByte(1)
      ..write(obj.interval)
      ..writeByte(2)
      ..write(obj.daysOfWeek)
      ..writeByte(3)
      ..write(obj.dayOfMonth)
      ..writeByte(4)
      ..write(obj.endDate);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RecurrencePatternAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TaskStatusAdapter extends TypeAdapter<TaskStatus> {
  @override
  final int typeId = 4;

  @override
  TaskStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return TaskStatus.open;
      case 1:
        return TaskStatus.assigned;
      case 2:
        return TaskStatus.inProgress;
      case 3:
        return TaskStatus.completed;
      case 4:
        return TaskStatus.cancelled;
      case 5:
        return TaskStatus.expired;
      default:
        return TaskStatus.open;
    }
  }

  @override
  void write(BinaryWriter writer, TaskStatus obj) {
    switch (obj) {
      case TaskStatus.open:
        writer.writeByte(0);
        break;
      case TaskStatus.assigned:
        writer.writeByte(1);
        break;
      case TaskStatus.inProgress:
        writer.writeByte(2);
        break;
      case TaskStatus.completed:
        writer.writeByte(3);
        break;
      case TaskStatus.cancelled:
        writer.writeByte(4);
        break;
      case TaskStatus.expired:
        writer.writeByte(5);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TaskStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class BudgetTypeAdapter extends TypeAdapter<BudgetType> {
  @override
  final int typeId = 5;

  @override
  BudgetType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return BudgetType.fixed;
      case 1:
        return BudgetType.hourly;
      case 2:
        return BudgetType.negotiable;
      default:
        return BudgetType.fixed;
    }
  }

  @override
  void write(BinaryWriter writer, BudgetType obj) {
    switch (obj) {
      case BudgetType.fixed:
        writer.writeByte(0);
        break;
      case BudgetType.hourly:
        writer.writeByte(1);
        break;
      case BudgetType.negotiable:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BudgetTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class RecurrenceTypeAdapter extends TypeAdapter<RecurrenceType> {
  @override
  final int typeId = 7;

  @override
  RecurrenceType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return RecurrenceType.daily;
      case 1:
        return RecurrenceType.weekly;
      case 2:
        return RecurrenceType.monthly;
      case 3:
        return RecurrenceType.yearly;
      default:
        return RecurrenceType.daily;
    }
  }

  @override
  void write(BinaryWriter writer, RecurrenceType obj) {
    switch (obj) {
      case RecurrenceType.daily:
        writer.writeByte(0);
        break;
      case RecurrenceType.weekly:
        writer.writeByte(1);
        break;
      case RecurrenceType.monthly:
        writer.writeByte(2);
        break;
      case RecurrenceType.yearly:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RecurrenceTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
