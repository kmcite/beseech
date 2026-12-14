import 'package:beseech/app/di.dart';
import 'package:beseech/business/configuration.dart';
import 'package:beseech/core/provider.dart';
import 'package:beseech/core/signal.dart';
import 'package:beseech/ui/design/beseech_design.dart';
import 'package:beseech/ui/widgets/beseech_components.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

class SettingsPage extends SignalConsumer {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final config = context(configurationControllerProvider);
    final isDark = config.dark.value;

    return SafeArea(
      child: Padding(
        padding: BeseechSpace.page,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Settings', style: context.sectionTitle),
            BeseechSpace.gapSm,
            BeseechSection(
              title: 'Appearance',
              child: BeseechThemeToggle(
                isDark: isDark,
                onSelectLight: () => config.setDark(false),
                onSelectDark: () => config.setDark(true),
              ),
            ),
            BeseechSpace.gapSm,
            BeseechSection(
              title: 'Data',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Reset removes every logged prayer and clears your profile.',
                    style: context.muted,
                  ),
                  BeseechSpace.gapSm,
                  BeseechDestructiveButton(
                    label: 'Reset all data',
                    onPressed: () => _confirmReset(context, config),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmReset(
    BuildContext context,
    ConfigurationController config,
  ) async {
    final agreed = await showCupertinoDialog<bool>(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: const Text('Reset everything?'),
        content: const Text(
          'This cannot be undone. All prayer logs and profile data will be removed.',
        ),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (agreed == true) await config.restoreApplication();
  }
}