
import 'package:hive/hive.dart';
part 'hive.g.dart';
@HiveType(typeId: 0)
class Vendor {
  @HiveField(0)
  String name;

  @HiveField(1)
  String email;

  @HiveField(2)
  String phone;

  @HiveField(3)
  String username;

  @HiveField(4)
  String password;

  Vendor(this.name, this.email, this.phone, this.username, this.password);
}
