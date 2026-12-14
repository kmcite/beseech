import 'package:beseech/domain/models/age_vysor.dart';
import 'package:beseech/domain/models/user.dart';
import 'package:objectbox/objectbox.dart';

@Entity()
class UserEntity {
  UserEntity({
    this.id = 0,
    this.knowsPubertyDate = false,
    this.name = '',
    DateTime? dateOfBirth,
    DateTime? dateOfPuberty,
    this.ageVysorIndex = 0,
  })  : dateOfBirth = dateOfBirth ?? DateTime(2000, 1, 1),
        dateOfPuberty = dateOfPuberty ?? DateTime(2013, 1, 1);

  @Id(assignable: true)
  int id;

  bool knowsPubertyDate;
  String name;

  @Property(type: PropertyType.date)
  DateTime dateOfBirth;

  @Property(type: PropertyType.date)
  DateTime dateOfPuberty;

  int ageVysorIndex;

  static const profileId = 1;

  User toDomain() {
    return User()
      ..knowsPubertyDate = knowsPubertyDate
      ..name = name
      ..dateOfBirth = dateOfBirth
      ..dateOfPuberty = dateOfPuberty
      ..ageVysor = AgeVysor.values[
          ageVysorIndex.clamp(0, AgeVysor.values.length - 1)];
  }

  static UserEntity fromDomain(User user) {
    return UserEntity(
      id: profileId,
      knowsPubertyDate: user.knowsPubertyDate,
      name: user.name,
      dateOfBirth: user.dateOfBirth,
      dateOfPuberty: user.dateOfPuberty,
      ageVysorIndex: user.ageVysor.index,
    );
  }
}