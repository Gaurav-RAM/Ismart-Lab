import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../feature/auth/auth_controller.dart';
import '../../../feature/auth/login_screen.dart';
import '../../../core/theme/lab_background.dart';
import '../../../common_widgets/common.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  static const routeName = '/dashboard';
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen>
    with TickerProviderStateMixin {
  late final TabController _tabController =
  TabController(length: 3, vsync: this);
  int railIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController.addListener(() {
      if (railIndex != _tabController.index) {
        setState(() => railIndex = _tabController.index);
      }
    });
  }

  void _signOut() {
    ref.read(authProvider.notifier).signOut();
    if (mounted) {
      Navigator.pushReplacementNamed(context, LoginScreen.routeName);
    }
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

    final tabViews = const [
      _HomeTab(),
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

    Widget header({Widget? bottom}) {
      return Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [cs.surfaceContainerHigh ?? cs.surface, cs.surface],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: AppBar(
          backgroundColor: Colors.transparent,
          centerTitle: false,
          titleSpacing: 16,
          title: Row(
            children: [
              CircleAvatar(
                radius: 14,
                backgroundColor: cs.primary,
                child: Icon(Icons.biotech, color: cs.onPrimary, size: 16),
              ),
              const SizedBox(width: 8),
              Text('iSmartLab', style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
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
          return Scaffold(
            appBar: PreferredSize(
              preferredSize: const Size.fromHeight(96),
              child: header(bottom: null),
            ),
            drawer: _SideMenu(
              currentIndex: _tabController.index,
              onSelectTab: (i) {
                _tabController.index = i;
                Navigator.pop(context);
              },
              onSignOut: () {
                Navigator.pop(context);
                _signOut();
              },
            ),
            body: LabBackground(
              child: TabBarView(controller: _tabController, children: tabViews),
            ),
            bottomNavigationBar: NavigationBar(
              selectedIndex: _tabController.index,
              onDestinationSelected: (i) =>
                  setState(() => _tabController.index = i),
              destinations: const [
                NavigationDestination(
                    icon: Icon(Icons.home_outlined),
                    selectedIcon: Icon(Icons.home),
                    label: 'Home'),
                NavigationDestination(
                    icon: Icon(Icons.bar_chart_outlined),
                    selectedIcon: Icon(Icons.bar_chart),
                    label: 'Reports'),
                NavigationDestination(
                    icon: Icon(Icons.person_outline),
                    selectedIcon: Icon(Icons.person),
                    label: 'Profile'),
              ],
            ),
          );
        }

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

class _HomeTab extends StatelessWidget {
  const _HomeTab();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return LayoutBuilder(builder: (context, c) {
      final wide = c.maxWidth > 880;

      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: wide ? 28 : 22,
              vertical: wide ? 26 : 22,
            ),
            decoration: BoxDecoration(
              color: cs.surfaceContainerLow ?? cs.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: cs.outlineVariant),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Smart Labs',
                    style: Theme.of(context)
                        .textTheme
                        .labelLarge
                        ?.copyWith(color: cs.primary)),
                const SizedBox(height: 6),
                Text(
                  'Future‑Ready All‑In‑One Solution\nFor Modern Labs',
                  style: (wide
                      ? Theme.of(context).textTheme.displaySmall
                      : Theme.of(context).textTheme.headlineSmall)
                      ?.copyWith(height: 1.12),
                ),
                const SizedBox(height: 10),
                Text(
                  'Your one‑stop solution for medical diagnostics with easy lab bookings, convenient home sample collection, and real‑time updates.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    FilledButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.person),
                      label: const Text('User App'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () {},
                      icon:
                      const Icon(Icons.admin_panel_settings_outlined),
                      label: const Text('Admin Panel'),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text('Book a quick call'),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                const Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    TrustBadge(icon: Icons.verified, label: 'Trustpilot 4.9'),
                    TrustBadge(icon: Icons.star, label: '5k+ Reviews'),
                    TrustBadge(icon: Icons.military_tech, label: 'Power Elite'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (wide)
            const Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: MockPanel(
                    title: 'Mobile Preview',
                    icon: Icons.phone_android,
                    gradientStartOpacity: 0.10,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: MockPanel(
                    title: 'Admin Dashboard',
                    icon: Icons.dashboard_customize,
                    gradientStartOpacity: 0.06,
                  ),
                ),
              ],
            )
          else
            const Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                MockPanel(
                  title: 'Mobile Preview',
                  icon: Icons.phone_android,
                  gradientStartOpacity: 0.10,
                ),
                SizedBox(height: 16),
                MockPanel(
                  title: 'Admin Dashboard',
                  icon: Icons.dashboard_customize,
                  gradientStartOpacity: 0.06,
                ),
              ],
            ),
          const SizedBox(height: 24),
          GridView.count(
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: MediaQuery.of(context).size.width > 900 ? 4 : 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            shrinkWrap: true,
            children: const [
              StatCard(icon: Icons.event_available, title: 'Appointments', value: '7'),
              StatCard(icon: Icons.home_filled, title: 'Home Collections', value: '14'),
              StatCard(icon: Icons.people_alt, title: 'New Customers', value: '9'),
              StatCard(icon: Icons.payments, title: 'Revenue', value: '\$905.15'),
            ],
          ),
          const SizedBox(height: 28),
          const FeaturesAndWorkflowSection(),
        ],
      );
    });
  }
}

class _SectionPanel extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  const _SectionPanel({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: cs.surfaceContainerLow ??
                Color.alphaBlend(cs.primary.withOpacity(0.04), cs.surface),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: cs.outlineVariant),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: cs.primary,
                child: Icon(icon, color: cs.onPrimary),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 4),
                    Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
                  ],
                ),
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
                  Text('Card ${i + 1}',
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 6),
                  Text('Some quick summary here',
                      style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// Private drawer widget kept in the same file so it's visible to the state class.
class _SideMenu extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onSelectTab;
  final VoidCallback onSignOut;

  const _SideMenu({
    required this.currentIndex,
    required this.onSelectTab,
    required this.onSignOut,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    Widget badge(String text, Color bg, Color fg) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          text,
          style: TextStyle(color: fg, fontSize: 12, fontWeight: FontWeight.w600),
        ),
      );
    }

    return Drawer(
      width: 320,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(right: Radius.circular(16)),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            Row(
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 14,
                      backgroundColor: cs.primary,
                      child: Icon(Icons.biotech, color: cs.onPrimary, size: 16),
                    ),
                    const SizedBox(width: 8),
                    Text('iSmartLab',
                        style: Theme.of(context).textTheme.titleMedium),
                  ],
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.of(context).pop(),
                  tooltip: 'Close',
                ),
              ],
            ),
            const SizedBox(height: 8),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              selected: currentIndex == 0,
              onTap: () => onSelectTab(0),
            ),
            ListTile(
              leading: const Icon(Icons.bar_chart),
              title: const Text('Reports'),
              selected: currentIndex == 1,
              onTap: () => onSelectTab(1),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Profile'),
              selected: currentIndex == 2,
              onTap: () => onSelectTab(2),
            ),
            const Divider(height: 24),
            ListTile(title: const Text("Why We're Different"), onTap: () {}),
            Theme(
              data:
              Theme.of(context).copyWith(dividerColor: Colors.transparent),
              child: const ExpansionTile(
                title: Text('Products'),
                childrenPadding: EdgeInsets.only(left: 8),
                children: [
                  ListTile(dense: true, title: Text('EMR Suite')),
                  ListTile(dense: true, title: Text('Telehealth')),
                  ListTile(dense: true, title: Text('Analytics')),
                ],
              ),
            ),
            Theme(
              data:
              Theme.of(context).copyWith(dividerColor: Colors.transparent),
              child: const ExpansionTile(
                title: Text('Pricing'),
                childrenPadding: EdgeInsets.only(left: 8),
                children: [
                  ListTile(dense: true, title: Text('Starter')),
                  ListTile(dense: true, title: Text('Growth')),
                  ListTile(dense: true, title: Text('Enterprise')),
                ],
              ),
            ),
            Theme(
              data:
              Theme.of(context).copyWith(dividerColor: Colors.transparent),
              child: const ExpansionTile(
                title: Text('Resources'),
                childrenPadding: EdgeInsets.only(left: 8),
                children: [
                  ListTile(dense: true, title: Text('Blog')),
                  ListTile(dense: true, title: Text('Docs')),
                  ListTile(dense: true, title: Text('FAQ')),
                ],
              ),
            ),
            ListTile(
              title: Row(
                children: [
                  const Text('Hire Us'),
                  const SizedBox(width: 8),
                  badge('NEW', Colors.pink.shade100, Colors.pink.shade700),
                ],
              ),
              onTap: () {},
            ),
            const SizedBox(height: 12),
            const ListTile(
              leading: Icon(Icons.call),
              title: Text('Book Demo Call'),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.explore),
              label: const Text('Explore Now'),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.shopping_bag_outlined),
              label: const Text('Buy Now'),
            ),
            const Divider(height: 32),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Sign out'),
              onTap: onSignOut,
            ),
          ],
        ),
      ),
    );
  }
}
