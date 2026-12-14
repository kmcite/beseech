import 'dart:async';

import 'package:beseech/core/provider.dart';
import 'package:beseech/core/signal.dart';
import 'package:beseech/domain/repositories/user_repository.dart';
import 'package:beseech/domain/models/age_vysor.dart';
import 'package:beseech/domain/models/user.dart';

class InformationController {
  InformationController(this._userRepository) {
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      ageTick.value = ageTick.value + 1;
    });
  }

  final UserRepository _userRepository;
  late final Timer _ticker;

  /// Bumps every second so age displays stay fresh.
  final ageTick = signal(0);

  Signal<User> get user => _userRepository.user;

  Duration get age => user.value.age;

  Future<void> setName(String value) =>
      _userRepository.save(user.value..name = value);

  Future<void> setDateOfBirth(DateTime value) =>
      _userRepository.save(user.value..dateOfBirth = value);

  Future<void> setDateOfPuberty(DateTime value) =>
      _userRepository.save(user.value..dateOfPuberty = value);

  Future<void> setKnowsPubertyDate(bool value) =>
      _userRepository.save(user.value..knowsPubertyDate = value);

  Future<void> setAgeVysor(AgeVysor value) =>
      _userRepository.save(user.value..ageVysor = value);

  void dispose() => _ticker.cancel();
}

final informationControllerProvider = provider(
  (c) => InformationController(c(userRepositoryProvider)),
);