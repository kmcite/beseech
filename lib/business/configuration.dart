import 'package:beseech/core/provider.dart';
import 'package:beseech/core/signal.dart';
import 'package:beseech/domain/models/settings.dart';
import 'package:beseech/domain/repositories/configuration_repository.dart';
import 'package:beseech/domain/repositories/prayers_repository.dart';
import 'package:beseech/domain/repositories/user_repository.dart';

class ConfigurationController {
  ConfigurationController(
    this._prayersRepository,
    this._userRepository,
    this._configurationRepository,
  ) {
    selectedDate.value = DateTime.now();
    dark.value = _configurationRepository.settings.value.isDark;
  }

  final PrayersRepository _prayersRepository;
  final UserRepository _userRepository;
  final ConfigurationRepository _configurationRepository;

  final selectedDate = signal(DateTime.now());
  final dark = signal(false);

  void setSelectedDate(DateTime value) {
    selectedDate.value = DateTime(value.year, value.month, value.day);
  }

  Future<void> setDark(bool value) async {
    dark.value = value;
    final next = Settings.fromJson(
      _configurationRepository.settings.value.toJson(),
    )..isDark = value;
    await _configurationRepository.save(next);
  }

  void toggleDark() => setDark(!dark.value);

  Future<void> restoreApplication() async {
    await _prayersRepository.removeAll();
    await _userRepository.reset();
  }
}

final configurationControllerProvider = provider(
  (c) => ConfigurationController(
    c(prayersRepositoryProvider),
    c(userRepositoryProvider),
    c(configurationRepositoryProvider),
  ),
);