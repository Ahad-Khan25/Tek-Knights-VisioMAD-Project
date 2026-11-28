import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/constants.dart';
import '../state/controllers.dart';
import 'intro/intro_screen.dart';

/// Phase 0 placeholder AppRoot for Teammate 1 (`lib/ui/app_root.dart`).
class AppRoot extends StatefulWidget {
  const AppRoot({super.key});

  @override
  State<AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<AppRoot> {
  bool _introDone = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppTerms.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF1565C0),
      ),
      home: !_introDone
          ? IntroScreen(
              onFinished: () {
                if (mounted) {
                  setState(() => _introDone = true);
                }
              },
            )
          : const _PhaseZeroHomeShell(),
    );
  }
}

class _PhaseZeroHomeShell extends StatelessWidget {
  const _PhaseZeroHomeShell();

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();
    final sectionsCtrl = context.watch<SectionsController>();
    final locationsCtrl = context.watch<LocationsController>();
    final supportCtrl = context.watch<SupportController>();

    return Scaffold(
      appBar: AppBar(
        title: Text('${AppTerms.appName} (${auth.currentUniversity.shortName})'),
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Center(
              child: Chip(
                label: Text(auth.isAdmin ? 'Admin' : 'User'),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          Card(
            child: ListTile(
              leading: const Icon(Icons.school),
              title: Text(auth.currentUniversity.name),
              subtitle: Text(
                '${sectionsCtrl.sections.length} ${AppTerms.sections} • '
                '${locationsCtrl.all.length} ${AppTerms.locations} • '
                '${supportCtrl.totalUnread} Unread ${AppTerms.messages}',
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            AppTerms.sections,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          ...sectionsCtrl.sections.map(
            (section) => Card(
              child: ListTile(
                title: Text(section.name),
                subtitle: Text(section.description ?? ''),
                trailing: Text('${section.locationCount} ${AppTerms.locations}'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
