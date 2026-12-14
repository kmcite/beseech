import 'package:beseech/domain/models/prayer_slot.dart';
import 'package:beseech/domain/models/prayer_status.dart';
import 'package:beseech/ui/design/beseech_design.dart';
import 'package:beseech/ui/prayer_visuals.dart';
import 'package:beseech/ui/widgets/beseech_components.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

class PrayerSlotCard extends StatelessWidget {
  const PrayerSlotCard({
    super.key,
    required this.slot,
    required this.status,
    required this.onTap,
  });

  final PrayerSlot slot;
  final PrayerStatus status;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = context.scheme;
    final tone = prayerStatusColor(status, scheme);

    return BeseechSurface(
      onTap: onTap,
      color: status == PrayerStatus.prayed
          ? scheme.primaryContainer.withValues(alpha: 0.35)
          : null,
      padding: BeseechSpace.rowInset,
      child: Row(
        children: [
          Icon(slot.icon, size: 22, color: tone),
          const SizedBox(width: BeseechSpace.sm),
          Expanded(
            child: Text(
              slot.label,
              style: context.cardTitle.copyWith(
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Icon(prayerStatusIcon(status), size: 22, color: tone),
        ],
      ),
    );
  }
}