import 'package:beseech/app/di.dart';
import 'package:beseech/core/provider.dart';
import 'package:beseech/core/signal.dart';
import 'package:beseech/domain/models/prayer_slot.dart';
import 'package:beseech/domain/models/prayer_status.dart';
import 'package:beseech/ui/dashboard/day_strip.dart';
import 'package:beseech/ui/dashboard/prayer_slot_card.dart';
import 'package:beseech/ui/dashboard/remaining_hero.dart';
import 'package:beseech/ui/design/beseech_design.dart';
import 'package:beseech/ui/formatting.dart';
import 'package:beseech/ui/widgets/beseech_components.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

class DashboardPage extends SignalConsumer {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final prayers = context(prayersControllerProvider);
    final profile = context(informationControllerProvider);
    final config = context(configurationControllerProvider);

    prayers.prayers.value;
    profile.user.value;
    final ledger = prayers.ledger(profile.user.value);
    final selected = config.selectedDate.value;
    final dayPrayer = prayers.prayerOn(selected);

    final greeting = profile.user.value.name.trim().isEmpty
        ? 'Assalamu alaikum'
        : 'Salam, ${profile.user.value.name.trim()}';

    return SafeArea(
      child: Padding(
        padding: BeseechSpace.page,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(greeting, style: context.sectionTitle),
                  BeseechSpace.gapXs,
                  Text(selected.humanReadable, style: context.muted),
                  BeseechSpace.gapSm,
                  RemainingHeroCard(ledger: ledger),
                  BeseechSpace.gapSm,
                  const DayStrip(),
                  BeseechSpace.gapSm,
                  const BeseechSectionHeader(title: 'Mark your salat'),
                  Text(
                    'Tap each row: pending → prayed → missed',
                    style: context.muted,
                  ),
                  BeseechSpace.gapSm,
                ],
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final slot = PrayerSlot.values[index];
                  final status =
                      dayPrayer?.statusFor(slot) ?? PrayerStatus.awaiting;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: BeseechSpace.xs),
                    child: PrayerSlotCard(
                      slot: slot,
                      status: status,
                      onTap: () => prayers.cycleSlot(selected, slot),
                    ),
                  );
                },
                childCount: PrayerSlot.values.length,
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(height: BeseechSpace.scrollBottom),
            ),
          ],
        ),
      ),
    );
  }
}