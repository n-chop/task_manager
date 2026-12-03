import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

part 'group.g.dart';

@HiveType(typeId: 5)
class Group {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  // Stores IconData.codePoint
  @HiveField(2)
  final int iconCodePoint;

  // Stores Color.value
  @HiveField(3)
  final int colorValue;

  @HiveField(4)
  final DateTime createdAt;

  const Group({
    required this.id,
    required this.name,
    required this.iconCodePoint,
    required this.colorValue,
    required this.createdAt,
  });

  IconData get icon => IconData(
        // ignore: non_const_argument_for_const_parameter
        iconCodePoint,
        fontFamily: 'MaterialIcons',
      );

  Color get color => Color(colorValue);

  Group copyWith({
    String? id,
    String? name,
    int? iconCodePoint,
    int? colorValue,
    DateTime? createdAt,
  }) {
    return Group(
      id: id ?? this.id,
      name: name ?? this.name,
      iconCodePoint: iconCodePoint ?? this.iconCodePoint,
      colorValue: colorValue ?? this.colorValue,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}