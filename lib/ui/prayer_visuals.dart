import 'package:beseech/ui/design/beseech_design.dart';
import 'package:beseech/domain/models/prayer_status.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

Color prayerStatusColor(PrayerStatus status, BeseechSemanticColors scheme) {
  return switch (status) {
    PrayerStatus.prayed => BeseechColors.ada,
    PrayerStatus.notPrayed => scheme.error,
    PrayerStatus.awaiting => BeseechColors.awaiting,
  };
}

IconData prayerStatusIcon(PrayerStatus status) {
  return switch (status) {
    PrayerStatus.prayed => CupertinoIcons.check_mark_circled_solid,
    PrayerStatus.notPrayed => CupertinoIcons.clear_circled_solid,
    PrayerStatus.awaiting => CupertinoIcons.clock_solid,
  };
}

String prayerStatusLabel(PrayerStatus status) {
  return switch (status) {
    PrayerStatus.prayed => 'Ada',
    PrayerStatus.notPrayed => 'Qaza',
    PrayerStatus.awaiting => 'Pending',
  };
}

Color prayerBoolColor(bool? value) {
  return switch (value) {
    true => BeseechColors.ada,
    false => BeseechColors.qaza,
    null => BeseechColors.accentWarm,
  };
}