import 'package:beseech/app/di.dart';
import 'package:beseech/core/provider.dart';
import 'package:beseech/core/signal.dart';
import 'package:beseech/domain/models/prayer.dart';
import 'package:beseech/domain/models/prayer_slot.dart';
import 'package:beseech/domain/models/prayer_status.dart';
import 'package:beseech/ui/design/beseech_design.dart';
import 'package:beseech/ui/prayer_visuals.dart';
import 'package:beseech/ui/beseech_date_picker.dart';
import 'package:beseech/ui/widgets/beseech_components.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

class DayStrip extends SignalConsumer {
  const DayStrip({super.key});

  static const _daysBeforeSelected = 14;
  static const _dayCount = 45;
  static const int _selectedIndex = _daysBeforeSelected;

  static DateTime _dateOnly(DateTime value) =>
      DateTime(value.year, value.month, value.day);

  static DateTime _anchorFor(DateTime selected) =>
      _dateOnly(selected).subtract(const Duration(days: _daysBeforeSelected));

  Future<void> _pickCustomDate(
    BuildContext context,
    ConfigurationController config,
  ) async {
    final now = DateTime.now();
    final picked = await showBeseechDatePicker(
      context,
      initialDate: _dateOnly(config.selectedDate.value),
      minimumDate: DateTime(2000),
      maximumDate: DateTime(now.year + 1, 12, 31),
    );
    if (picked != null) {
      config.setSelectedDate(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final config = context(configurationControllerProvider);
    final prayers = context(prayersControllerProvider);
    final selected = config.selectedDate.value;
    prayers.prayers.value;
    final today = _dateOnly(DateTime.now());
    final onToday = _sameDay(selected, today);
    final scheme = context.scheme;

    return BeseechSection(
      title: 'Day',
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CupertinoButton(
            padding: EdgeInsets.zero,
            minimumSize: const Size(36, 36),
            onPressed: onToday ? null : () => config.setSelectedDate(today),
            child: Icon(
              CupertinoIcons.arrow_uturn_left,
              size: 20,
              color: onToday ? scheme.onSurfaceVariant : scheme.primary,
            ),
          ),
          CupertinoButton(
            padding: EdgeInsets.zero,
            minimumSize: const Size(36, 36),
            onPressed: () => _pickCustomDate(context, config),
            child: Icon(
              CupertinoIcons.calendar,
              size: 20,
              color: scheme.primary,
            ),
          ),
        ],
      ),
      child: _DayStripScroller(
        key: ValueKey(_anchorFor(selected)),
        anchor: _anchorFor(selected),
        selected: selected,
        prayers: prayers,
        onSelect: config.setSelectedDate,
      ),
    );
  }

  static bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}

class _DayStripScroller extends StatefulWidget {
  const _DayStripScroller({
    super.key,
    required this.anchor,
    required this.selected,
    required this.prayers,
    required this.onSelect,
  });

  final DateTime anchor;
  final DateTime selected;
  final PrayersController prayers;
  final void Function(DateTime date) onSelect;

  static const double _tileWidth = 88;
  static const double _stripHeight = 92;
  static const double _tileGap = BeseechSpace.xs;

  @override
  State<_DayStripScroller> createState() => _DayStripScrollerState();
}

class _DayStripScrollerState extends State<_DayStripScroller> {
  final _scroll = ScrollController();

  double get _tileStride => _DayStripScroller._tileWidth + _DayStripScroller._tileGap;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToSelected(false));
  }

  @override
  void didUpdateWidget(_DayStripScroller oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!DayStrip._sameDay(oldWidget.selected, widget.selected)) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToSelected(true));
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _scrollToSelected(bool animate) {
    if (!_scroll.hasClients) return;
    final target = DayStrip._selectedIndex * _tileStride;
    final max = _scroll.position.maxScrollExtent;
    final offset = target.clamp(0.0, max);
    if (animate) {
      _scroll.animateTo(
        offset,
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOutCubic,
      );
    } else {
      _scroll.jumpTo(offset);
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.scheme;
    final selected = widget.selected;

    return SizedBox(
      height: _DayStripScroller._stripHeight,
      child: ListView.builder(
        controller: _scroll,
        scrollDirection: Axis.horizontal,
        itemCount: DayStrip._dayCount,
        itemBuilder: (context, index) {
          final date = widget.anchor.add(Duration(days: index));
          final isSelected = DayStrip._sameDay(date, selected);
          final dayPrayer = widget.prayers.prayerOn(date);

          return Padding(
            padding: const EdgeInsets.only(right: _DayStripScroller._tileGap),
            child: GestureDetector(
              onTap: () => widget.onSelect(date),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: _DayStripScroller._tileWidth,
                decoration: BoxDecoration(
                  color: isSelected
                      ? scheme.primary
                      : scheme.surfaceContainerHighest.withValues(alpha: 0.85),
                  border: Border.all(
                    color: isSelected
                        ? scheme.primary
                        : BeseechStroke.line(context),
                    width: BeseechStroke.width,
                  ),
                ),
                padding: BeseechSpace.cardInset,
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _weekday(date.weekday),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: isSelected
                                  ? scheme.onPrimary
                                  : scheme.onSurfaceVariant,
                            ),
                          ),
                          Text(
                            '${date.day}',
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w800,
                              height: 1.05,
                              color: isSelected
                                  ? scheme.onPrimary
                                  : scheme.onSurface,
                            ),
                          ),
                        ],
                      ),
                    ),
                    _SalatDots(
                      prayer: dayPrayer,
                      scheme: scheme,
                      onPrimary: isSelected,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  static String _weekday(int day) {
    const labels = ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'];
    return labels[day - 1];
  }
}

class _SalatDots extends StatelessWidget {
  const _SalatDots({
    required this.prayer,
    required this.scheme,
    required this.onPrimary,
  });

  final Prayer? prayer;
  final BeseechSemanticColors scheme;
  final bool onPrimary;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < PrayerSlot.values.length; i++) ...[
          if (i > 0) const SizedBox(height: 3),
          _Dot(
            status: prayer?.statusFor(PrayerSlot.values[i]) ??
                PrayerStatus.awaiting,
            scheme: scheme,
            onPrimary: onPrimary,
          ),
        ],
      ],
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({
    required this.status,
    required this.scheme,
    required this.onPrimary,
  });

  final PrayerStatus status;
  final BeseechSemanticColors scheme;
  final bool onPrimary;

  @override
  Widget build(BuildContext context) {
    final tone = onPrimary
        ? switch (status) {
            PrayerStatus.prayed => scheme.onPrimary,
            PrayerStatus.notPrayed => const Color(0xFFFFCDD2),
            PrayerStatus.awaiting => scheme.onPrimary.withValues(alpha: 0.35),
          }
        : prayerStatusColor(status, scheme);

    final filled = status != PrayerStatus.awaiting;

    return Container(
      width: 7,
      height: 7,
      decoration: BoxDecoration(
        color: filled ? tone : const Color(0x00000000),
        border: Border.all(
          color: tone,
          width: status == PrayerStatus.awaiting ? BeseechStroke.width : 0,
        ),
      ),
    );
  }
}