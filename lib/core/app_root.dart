import 'package:beseech/core/provider.dart';
import 'package:beseech/core/router.dart';
import 'package:beseech/ui/shell/beseech_shell.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

final appRouterProvider = provider<AppRouter>(
  (_) => AppRouter(home: const BeseechShell()),
);

extension BeseechNavigation on BuildContext {
  AppRouter readRouter() => appRouterProvider(this);

  void pushPage(Widget page) => readRouter().push(page);

  void popPage() => readRouter().pop();
}