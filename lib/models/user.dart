import 'package:hive/hive.dart';

part 'user.g.dart';

@HiveType(typeId: 1)
class User extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  int queueNumber;

  @HiveField(3)
  final String email;

  User({
    required this.id,
    required this.name,
    required this.queueNumber,
    required this.email,
  });
}
