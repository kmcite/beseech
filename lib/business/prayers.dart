import 'package:beseech/core/provider.dart';
import 'package:beseech/core/signal.dart';
import 'package:beseech/domain/models/prayer.dart';
import 'package:beseech/domain/models/prayer_slot.dart';
import 'package:beseech/domain/models/user.dart';
import 'package:beseech/domain/repositories/prayers_repository.dart';
import 'package:beseech/domain/services/prayer_ledger.dart';

class PrayersController {
  PrayersController(this._repository);

  final PrayersRepository _repository;

  Signal<List<Prayer>> get prayers => _repository.prayers;

  List<Prayer> get records => List<Prayer>.from(prayers.value);

  PrayerLedger ledger(User user) =>
      PrayerLedger(user: user, prayers: prayers.value);

  Prayer? prayerOn(DateTime date) =>
      _repository.byDate(PrayersRepository.dateOnly(date));

  Future<Prayer> ensureDay(DateTime date) async {
    final day = PrayersRepository.dateOnly(date);
    final existing = _repository.byDate(day);
    if (existing != null) return existing;
    final created = Prayer(date: day);
    await _repository.put(created);
    return created;
  }

  Future<void> cycleSlot(DateTime date, PrayerSlot slot) async {
    final prayer = await ensureDay(date);
    prayer.cycleSlot(slot);
    await _repository.put(prayer);
  }

  Future<void> deleteDay(Prayer prayer) => _repository.remove(prayer);
}

final prayersControllerProvider = provider(
  (c) => PrayersController(c(prayersRepositoryProvider)),
);