import 'package:hive/hive.dart';
import 'package:queue_management/models/user.dart';

part 'queue.g.dart';

@HiveType(typeId: 0)
class Queue extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String description;

  @HiveField(3)
  List<User> users;

  @HiveField(4)
  int currentNumber;

  @HiveField(5)
  int lastNumber;

  Queue({
    required this.id,
    required this.name,
    required this.description,
    required this.users,
    this.currentNumber = 0,
    this.lastNumber = 0,
  });
}
