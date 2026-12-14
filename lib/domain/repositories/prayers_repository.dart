import 'dart:async';

import 'package:beseech/core/provider.dart';
import 'package:beseech/core/signal.dart';
import 'package:beseech/domain/models/prayer.dart';
import 'package:beseech/domain/store.dart';
import 'package:beseech/objectbox.g.dart';

class PrayersRepository {
  PrayersRepository(Store store) : _box = store.box<Prayer>() {
    _watch = _box
        .query()
        .watch(triggerImmediately: true)
        .map((q) => q.find())
        .listen(_onPrayersChanged);
  }

  final Box<Prayer> _box;
  final prayers = signal<List<Prayer>>(const []);

  StreamSubscription<List<Prayer>>? _watch;

  void _onPrayersChanged(List<Prayer> value) {
    final sorted = List<Prayer>.from(value)
      ..sort((a, b) => b.date.compareTo(a.date));
    prayers.value = sorted;
  }

  static DateTime dateOnly(DateTime value) =>
      DateTime(value.year, value.month, value.day);

  static bool dateOnlyComparison(DateTime one, DateTime other) {
    return one.year == other.year &&
        one.month == other.month &&
        one.day == other.day;
  }

  Prayer? byDate(DateTime dateOnly) {
    for (final prayer in prayers.value) {
      if (dateOnlyComparison(prayer.date, dateOnly)) return prayer;
    }
    return null;
  }

  Future<void> put(Prayer prayer) async => _box.put(prayer);

  Future<void> remove(Prayer prayer) async {
    if (prayer.id == 0) return;
    _box.remove(prayer.id);
  }

  Future<void> removeAll() async => _box.removeAll();

  void dispose() => _watch?.cancel();
}

final prayersRepositoryProvider = provider(
  (c) => PrayersRepository(c(storeProvider)),
);