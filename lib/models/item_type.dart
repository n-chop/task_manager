import 'package:hive/hive.dart';

part 'item_type.g.dart';

@HiveType(typeId: 4)
enum ItemType {
  @HiveField(0)
  task("Task"),

  @HiveField(1)
  idea("Idea");

  final String label;

  const ItemType(this.label);
}