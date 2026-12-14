import 'package:beseech/app/di.dart';
import 'package:beseech/core/provider.dart';
import 'package:beseech/core/signal.dart';
import 'package:beseech/domain/models/prayer.dart';
import 'package:beseech/domain/models/prayer_slot.dart';
import 'package:beseech/ui/design/beseech_design.dart';
import 'package:beseech/ui/formatting.dart';
import 'package:beseech/ui/prayer_visuals.dart';
import 'package:beseech/ui/widgets/beseech_components.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

class HistoryPage extends SignalConsumer {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final prayers = context(prayersControllerProvider);
    prayers.prayers.value;
    final records = prayers.records;

    return SafeArea(
      child: Padding(
        padding: BeseechSpace.page,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('History', style: context.sectionTitle),
            Text('Every day you have logged', style: context.muted),
            BeseechSpace.gapSm,
            Expanded(
              child: records.isEmpty
                  ? const BeseechEmptyState(
                      icon: CupertinoIcons.clock,
                      message: 'No logged days yet.\nStart on the Today tab.',
                    )
                  : ListView.separated(
                      itemCount: records.length,
                      separatorBuilder: (_, _) => BeseechSpace.gapSm,
                      itemBuilder: (context, index) {
                        return _HistoryTile(prayer: records[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HistoryTile extends SignalConsumer {
  const _HistoryTile({required this.prayer});

  final Prayer prayer;

  @override
  Widget build(BuildContext context) {
    final scheme = context.scheme;

    return BeseechSection(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(prayer.date.humanReadable, style: context.cardTitle),
          BeseechSpace.gapSm,
          Row(
            children: [
              BeseechSummaryStat(
                label: 'Ada',
                value: '${prayer.adaCount}',
                icon: CupertinoIcons.check_mark_circled_solid,
                tone: BeseechColors.ada,
              ),
              BeseechSpace.gapSm,
              BeseechSummaryStat(
                label: 'Qaza',
                value: '${prayer.qazaCount}',
                icon: CupertinoIcons.clear_circled_solid,
                tone: BeseechColors.qaza,
              ),
              BeseechSpace.gapSm,
              BeseechSummaryStat(
                label: 'Left',
                value: '${prayer.awaitingCount}',
                icon: CupertinoIcons.clock_solid,
                tone: BeseechColors.awaiting,
              ),
            ],
          ),
          BeseechSpace.gapSm,
          Wrap(
            spacing: BeseechSpace.xs,
            runSpacing: BeseechSpace.xs,
            children: [
              for (final slot in PrayerSlot.values)
                BeseechPill(
                  icon: prayerStatusIcon(prayer.statusFor(slot)),
                  label: slot.label,
                  tone: prayerStatusColor(prayer.statusFor(slot), scheme),
                ),
            ],
          ),
        ],
      ),
    );
  }
}