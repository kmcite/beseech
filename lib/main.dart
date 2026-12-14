import 'package:beseech/app/di.dart';
import 'package:beseech/core/provider.dart';
import 'package:beseech/core/signal.dart';
import 'package:beseech/objectbox.g.dart';
import 'package:beseech/ui/theme/beseech_theme.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path/path.dart' show join;
import 'package:path_provider/path_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final dir = await getApplicationDocumentsDirectory();
  final info = await PackageInfo.fromPlatform();
  final path = join(dir.path, info.appName);

  Store store;
  try {
    store = await openStore(directory: path);
  } on ObjectBoxException catch (e) {
    final msg = e.message.toLowerCase();
    if (msg.contains('from model') ||
        msg.contains('schema') ||
        msg.contains('index id')) {
      Store.removeDbFiles(path);
      store = await openStore(directory: path);
    } else {
      rethrow;
    }
  }

  runApp(
    ProviderScope(
      overrides: [
        storeProvider.provide(store),
      ],
      child: const BeseechApp(),
    ),
  );
}

class BeseechApp extends SignalConsumer {
  const BeseechApp({super.key});

  @override
  Widget build(BuildContext context) {
    final config = context(configurationControllerProvider);
    final router = context(appRouterProvider);
    final isDark = config.dark.value;

    return CupertinoApp.router(
      routerConfig: router.config,
      debugShowCheckedModeBanner: false,
      theme: isDark ? BeseechTheme.dark() : BeseechTheme.light(),
    );
  }
}