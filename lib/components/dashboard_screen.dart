import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'auth_controller.dart';
import 'login_screen.dart';
import 'lab_background.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  static const routeName = '/dashboard';
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen>
    with TickerProviderStateMixin {
  late final TabController _tabController = TabController(length: 3, vsync: this);
  int railIndex = 0;

  @override
  void initState() {
    super.initState();
    // Keep NavigationRail selection in sync with TabBar/TabBarView changes
    _tabController.addListener(() {
      if (railIndex != _tabController.index) {
        setState(() => railIndex = _tabController.index);
      }
    });
  }

  void _signOut() {
    ref.read(authProvider.notifier).signOut();
    Navigator.pushReplacementNamed(context, LoginScreen.routeName);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    final tabs = const [
      Tab(text: 'Home', icon: Icon(Icons.home)),
      Tab(text: 'Reports', icon: Icon(Icons.bar_chart)),
      Tab(text: 'Profile', icon: Icon(Icons.person)),
    ];

    final tabViews = [
      _SectionPanel(
        title: 'Welcome',
        subtitle: 'Your lab snapshot',
        icon: Icons.dashboard,
      ),
      _SectionPanel(
        title: 'Reports',
        subtitle: 'Analytics and exports',
        icon: Icons.query_stats,
      ),
      _SectionPanel(
        title: 'Profile',
        subtitle: 'Account and preferences',
        icon: Icons.person_pin,
      ),
    ];

    // Header with optional TabBar as bottom
    Widget header({Widget? bottom}) {
      return Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [cs.primary.withOpacity(0.12), cs.surface],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: AppBar(
          backgroundColor: Colors.transparent,
          title: const Text('iSmart Lab'),
          actions: [
            IconButton(onPressed: _signOut, icon: const Icon(Icons.logout)),
          ],
          bottom: bottom == null
              ? null
              : PreferredSize(
            preferredSize: const Size.fromHeight(48),
            child: bottom,
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 900;

        if (!wide) {
          // Mobile/tablet: TabBar at the bottom, Drawer with menu items
          return Scaffold(
            appBar: PreferredSize(
              preferredSize: const Size.fromHeight(96),
              child: header(bottom: null), // no TabBar in the AppBar on narrow screens
            ),
            drawer: Drawer(
              child: SafeArea(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    const DrawerHeader(
                      child: ListTile(
                        leading: Icon(Icons.biotech, size: 36),
                        title: Text('iSmart Lab'),
                        subtitle: Text('Dashboard'),
                      ),
                    ),
                    ListTile(
                      leading: const Icon(Icons.home),
                      title: const Text('Home'),
                      selected: _tabController.index == 0,
                      onTap: () {
                        _tabController.index = 0;
                        Navigator.pop(context);
                      },
                    ),
                    ListTile(
                      leading: const Icon(Icons.bar_chart),
                      title: const Text('Reports'),
                      selected: _tabController.index == 1,
                      onTap: () {
                        _tabController.index = 1;
                        Navigator.pop(context);
                      },
                    ),
                    ListTile(
                      leading: const Icon(Icons.person),
                      title: const Text('Profile'),
                      selected: _tabController.index == 2,
                      onTap: () {
                        _tabController.index = 2;
                        Navigator.pop(context);
                      },
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.logout),
                      title: const Text('Sign out'),
                      onTap: () {
                        Navigator.pop(context);
                        _signOut();
                      },
                    ),
                  ],
                ),
              ),
            ),
            body: LabBackground(
              child: TabBarView(controller: _tabController, children: tabViews),
            ),
            bottomNavigationBar: Material(
              // Ensures ink/indicator render correctly
              color: cs.surface,
              child: SafeArea(
                top: false,
                child: TabBar(
                  controller: _tabController,
                  tabs: tabs,
                ),
              ),
            ),
          );
        }

        // Wide: keep TabBar in the header and NavigationRail at the side
        return Scaffold(
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(96),
            child: header(
              bottom: TabBar(controller: _tabController, tabs: tabs),
            ),
          ),
          body: LabBackground(
            child: Row(
              children: [
                NavigationRail(
                  selectedIndex: railIndex,
                  onDestinationSelected: (i) => setState(() {
                    railIndex = i;
                    _tabController.index = i;
                  }),
                  labelType: NavigationRailLabelType.all,
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.home_outlined),
                      selectedIcon: Icon(Icons.home),
                      label: Text('Home'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.bar_chart_outlined),
                      selectedIcon: Icon(Icons.bar_chart),
                      label: Text('Reports'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.person_outline),
                      selectedIcon: Icon(Icons.person),
                      label: Text('Profile'),
                    ),
                  ],
                ),
                const VerticalDivider(width: 1),
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: tabViews,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SectionPanel extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  const _SectionPanel({required this.title, required this.subtitle, required this.icon});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: cs.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: cs.primary,
                child: Icon(icon, color: cs.onPrimary),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 4),
                  Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          shrinkWrap: true,
          children: List.generate(
            4,
                (i) => Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  colors: [cs.primary.withOpacity(0.12), cs.surface],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(color: cs.outlineVariant),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.insert_chart, color: cs.primary),
                  const SizedBox(height: 12),
                  Text('Card ${i + 1}', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 6),
                  Text('Some quick summary here', style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
