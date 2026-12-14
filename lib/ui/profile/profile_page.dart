import 'package:beseech/app/di.dart';
import 'package:beseech/core/provider.dart';
import 'package:beseech/core/signal.dart';
import 'package:beseech/domain/models/age_vysor.dart';
import 'package:beseech/ui/beseech_date_picker.dart';
import 'package:beseech/ui/design/beseech_design.dart';
import 'package:beseech/ui/formatting.dart';
import 'package:beseech/ui/widgets/beseech_components.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

class ProfilePage extends SignalConsumer {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = context(informationControllerProvider);
    final prayers = context(prayersControllerProvider);
    profile.user.value;
    profile.ageTick.value;

    final user = profile.user.value;
    final ledger = prayers.ledger(user);

    return SafeArea(
      child: Padding(
        padding: BeseechSpace.page,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('You', style: context.sectionTitle),
              Text(
                'Used to estimate remaining prayers since obligation',
                style: context.muted,
              ),
              BeseechSpace.gapSm,
              BeseechSection(
                title: 'Identity',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const BeseechFieldLabel('Name'),
                    _NameField(
                      value: user.name,
                      onChanged: profile.setName,
                    ),
                    BeseechSpace.gapSm,
                    BeseechSurface(
                      color: context.scheme.primaryContainer.withValues(alpha: 0.5),
                      padding: BeseechSpace.cardInset,
                      child: Text(
                        user.ageVysor.format(profile.age),
                        textAlign: TextAlign.center,
                        style: context.sectionTitle.copyWith(
                          color: context.scheme.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              BeseechSpace.gapSm,
              BeseechSection(
                title: 'Dates',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const BeseechFieldLabel('Date of birth'),
                    BeseechActionButton(
                      label: user.dateOfBirth.humanReadable,
                      onPressed: () => _pickDate(
                        context,
                        initial: user.dateOfBirth,
                        onPicked: profile.setDateOfBirth,
                      ),
                    ),
                    BeseechSpace.gapSm,
                    BeseechToggleRow(
                      title: 'I know my puberty date',
                      subtitle:
                          'Otherwise we estimate from birth + 13 years',
                      value: user.knowsPubertyDate,
                      onChanged: profile.setKnowsPubertyDate,
                    ),
                    if (user.knowsPubertyDate) ...[
                      BeseechSpace.gapSm,
                      const BeseechFieldLabel('Puberty / obligation start'),
                      BeseechActionButton(
                        label: user.dateOfPuberty.humanReadable,
                        onPressed: () => _pickDate(
                          context,
                          initial: user.dateOfPuberty,
                          onPicked: profile.setDateOfPuberty,
                        ),
                      ),
                    ],
                    BeseechSpace.gapSm,
                    Text(
                      'Obligation from ${user.prayerObligationStart.humanReadable}',
                      style: context.muted,
                    ),
                  ],
                ),
              ),
              BeseechSpace.gapSm,
              BeseechSection(
                title: 'Age display',
                child: Wrap(
                  spacing: BeseechSpace.xs,
                  runSpacing: BeseechSpace.xs,
                  children: [
                    for (final unit in AgeVysor.values)
                      BeseechChoiceChip(
                        label: unit.name.toUpperCase(),
                        selected: unit == user.ageVysor,
                        onTap: unit == user.ageVysor
                            ? null
                            : () => profile.setAgeVysor(unit),
                      ),
                  ],
                ),
              ),
              BeseechSpace.gapSm,
              BeseechSection(
                title: 'Lifetime snapshot',
                child: Column(
                  children: [
                    _FactRow(
                      label: 'Days under obligation',
                      value: '${ledger.obligationDays}',
                    ),
                    _FactRow(
                      label: 'Prayers logged (ada)',
                      value: '${ledger.lifetimeAda}',
                    ),
                    _FactRow(
                      label: 'Remaining estimate',
                      value: '${ledger.remainingPrayers}',
                    ),
                  ],
                ),
              ),
              SizedBox(height: BeseechSpace.scrollBottom),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickDate(
    BuildContext context, {
    required DateTime initial,
    required Future<void> Function(DateTime) onPicked,
  }) async {
    final picked = await showBeseechDatePicker(
      context,
      initialDate: initial,
      minimumDate: DateTime(1950),
      maximumDate: DateTime.now(),
    );
    if (picked != null) await onPicked(picked);
  }
}

class _NameField extends StatefulWidget {
  const _NameField({required this.value, required this.onChanged});

  final String value;
  final ValueChanged<String> onChanged;

  @override
  State<_NameField> createState() => _NameFieldState();
}

class _NameFieldState extends State<_NameField> {
  late final TextEditingController _controller =
      TextEditingController(text: widget.value);

  @override
  void didUpdateWidget(covariant _NameField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value && widget.value != _controller.text) {
      _controller.text = widget.value;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BeseechSurface(
      padding: EdgeInsets.zero,
      child: CupertinoTextField(
        controller: _controller,
        onChanged: widget.onChanged,
        style: context.bodyStrong,
        placeholder: 'Your name',
        padding: BeseechSpace.fieldInset,
        decoration: const BoxDecoration(),
      ),
    );
  }
}

class _FactRow extends StatelessWidget {
  const _FactRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: BeseechSpace.xs),
      child: Row(
        children: [
          Expanded(child: Text(label, style: context.muted)),
          Text(
            value,
            style: context.bodyStrong.copyWith(fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}