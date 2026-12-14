import 'package:beseech/ui/dashboard/dashboard_page.dart';
import 'package:beseech/ui/history/history_page.dart';
import 'package:beseech/ui/profile/profile_page.dart';
import 'package:beseech/ui/settings/settings_page.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

class BeseechShell extends StatelessWidget {
  const BeseechShell({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.house),
            activeIcon: Icon(CupertinoIcons.house_fill),
            label: 'Today',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.clock),
            activeIcon: Icon(CupertinoIcons.clock_fill),
            label: 'History',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.person),
            activeIcon: Icon(CupertinoIcons.person_fill),
            label: 'You',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.settings),
            activeIcon: Icon(CupertinoIcons.settings_solid),
            label: 'Settings',
          ),
        ],
      ),
      tabBuilder: (context, index) {
        final page = switch (index) {
          0 => const DashboardPage(),
          1 => const HistoryPage(),
          2 => const ProfilePage(),
          _ => const SettingsPage(),
        };
        return CupertinoPageScaffold(
          backgroundColor:
              CupertinoTheme.of(context).scaffoldBackgroundColor,
          child: page,
        );
      },
    );
  }
}