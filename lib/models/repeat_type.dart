import 'package:hive/hive.dart';

part 'repeat_type.g.dart';

@HiveType(typeId: 6)
enum RepeatType {
  @HiveField(0)
  none,

  @HiveField(1)
  daily,

  @HiveField(2)
  weekly,

  @HiveField(3)
  monthly,

  @HiveField(4)
  yearly,

  @HiveField(5)
  custom,
}