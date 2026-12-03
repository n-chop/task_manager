// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CategoryAdapter extends TypeAdapter<Category> {
  @override
  final int typeId = 1;

  @override
  Category read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return Category.household;
      case 1:
        return Category.university;
      case 2:
        return Category.work;
      case 3:
        return Category.health;
      case 4:
        return Category.hobbies;
      case 5:
        return Category.shopping;
      default:
        return Category.household;
    }
  }

  @override
  void write(BinaryWriter writer, Category obj) {
    switch (obj) {
      case Category.household:
        writer.writeByte(0);
        break;
      case Category.university:
        writer.writeByte(1);
        break;
      case Category.work:
        writer.writeByte(2);
        break;
      case Category.health:
        writer.writeByte(3);
        break;
      case Category.hobbies:
        writer.writeByte(4);
        break;
      case Category.shopping:
        writer.writeByte(5);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CategoryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
