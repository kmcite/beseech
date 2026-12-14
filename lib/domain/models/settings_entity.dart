import 'package:beseech/domain/models/settings.dart';
import 'package:objectbox/objectbox.dart';

@Entity()
class SettingsEntity {
  SettingsEntity({
    this.id = 0,
    this.isDark = false,
    this.borderRadius = 8,
    this.padding = 8,
    this.colorIndex = 0,
  });

  @Id(assignable: true)
  int id;

  bool isDark;
  double borderRadius;
  double padding;
  int colorIndex;

  static const settingsId = 1;

  Settings toDomain() => Settings.fromJson({
        'isDark': isDark,
        'borderRadius': borderRadius,
        'padding': padding,
        'colorIndex': colorIndex,
      });

  static SettingsEntity fromDomain(Settings settings) {
    return SettingsEntity(
      id: settingsId,
      isDark: settings.isDark,
      borderRadius: settings.borderRadius,
      padding: settings.padding,
      colorIndex: settings.colorIndex,
    );
  }
}