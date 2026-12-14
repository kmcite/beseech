import 'package:beseech/core/provider.dart';
import 'package:beseech/core/signal.dart';
import 'package:beseech/domain/models/settings.dart';
import 'package:beseech/domain/models/settings_entity.dart';
import 'package:beseech/domain/store.dart';
import 'package:beseech/objectbox.g.dart';

class ConfigurationRepository {
  ConfigurationRepository(Store store) : _store = store {
    final box = store.box<SettingsEntity>();
    var row = box.get(SettingsEntity.settingsId);
    if (row == null) {
      row = SettingsEntity(id: SettingsEntity.settingsId);
      box.put(row);
    }
    settings.value = row.toDomain();
  }

  final Store _store;
  final settings = signal(Settings());

  Future<void> save(Settings value) async {
    settings.value = value;
    _store.box<SettingsEntity>().put(SettingsEntity.fromDomain(value));
  }

  void dispose() {}
}

final configurationRepositoryProvider = provider(
  (c) => ConfigurationRepository(c(storeProvider)),
);