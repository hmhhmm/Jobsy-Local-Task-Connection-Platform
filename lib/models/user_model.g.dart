// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserAdapter extends TypeAdapter<User> {
  @override
  final int typeId = 0;

  @override
  User read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return User(
      id: fields[0] as String,
      email: fields[1] as String,
      name: fields[2] as String,
      phoneNumber: fields[3] as String?,
      profileImageUrl: fields[4] as String?,
      userType: fields[5] as UserType,
      createdAt: fields[6] as DateTime,
      updatedAt: fields[7] as DateTime,
      isVerified: fields[8] as bool,
      isPremium: fields[9] as bool,
      rating: fields[10] as double?,
      totalReviews: fields[11] as int,
      bio: fields[12] as String?,
      skills: (fields[13] as List).cast<String>(),
      location: fields[14] as Location?,
      hourlyRate: fields[15] as double?,
      certifications: (fields[16] as List).cast<String>(),
      backgroundCheckCompleted: fields[17] as bool,
      preferredLanguage: fields[18] as String?,
      preferences: (fields[19] as Map?)?.cast<String, dynamic>(),
    );
  }

  @override
  void write(BinaryWriter writer, User obj) {
    writer
      ..writeByte(20)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.email)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(3)
      ..write(obj.phoneNumber)
      ..writeByte(4)
      ..write(obj.profileImageUrl)
      ..writeByte(5)
      ..write(obj.userType)
      ..writeByte(6)
      ..write(obj.createdAt)
      ..writeByte(7)
      ..write(obj.updatedAt)
      ..writeByte(8)
      ..write(obj.isVerified)
      ..writeByte(9)
      ..write(obj.isPremium)
      ..writeByte(10)
      ..write(obj.rating)
      ..writeByte(11)
      ..write(obj.totalReviews)
      ..writeByte(12)
      ..write(obj.bio)
      ..writeByte(13)
      ..write(obj.skills)
      ..writeByte(14)
      ..write(obj.location)
      ..writeByte(15)
      ..write(obj.hourlyRate)
      ..writeByte(16)
      ..write(obj.certifications)
      ..writeByte(17)
      ..write(obj.backgroundCheckCompleted)
      ..writeByte(18)
      ..write(obj.preferredLanguage)
      ..writeByte(19)
      ..write(obj.preferences);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class LocationAdapter extends TypeAdapter<Location> {
  @override
  final int typeId = 2;

  @override
  Location read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Location(
      latitude: fields[0] as double,
      longitude: fields[1] as double,
      address: fields[2] as String,
      city: fields[3] as String,
      state: fields[4] as String,
      country: fields[5] as String,
      postalCode: fields[6] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Location obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.latitude)
      ..writeByte(1)
      ..write(obj.longitude)
      ..writeByte(2)
      ..write(obj.address)
      ..writeByte(3)
      ..write(obj.city)
      ..writeByte(4)
      ..write(obj.state)
      ..writeByte(5)
      ..write(obj.country)
      ..writeByte(6)
      ..write(obj.postalCode);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LocationAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class UserTypeAdapter extends TypeAdapter<UserType> {
  @override
  final int typeId = 1;

  @override
  UserType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return UserType.user;
      case 1:
        return UserType.worker;
      default:
        return UserType.user;
    }
  }

  @override
  void write(BinaryWriter writer, UserType obj) {
    switch (obj) {
      case UserType.user:
        writer.writeByte(0);
        break;
      case UserType.worker:
        writer.writeByte(1);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
