import 'package:eme_app_systemmanager/data/providers.dart';
import 'package:eme_app_systemmanager/features/server/server_page.dart';
import 'package:eme_app_systemmanager/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('snapshots dialog shows the loaded list', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          serverInfoProvider.overrideWith(
            (ref) async => <String, dynamic>{
              'nodeid': 'n1',
              'clusterid': 'c1',
              'catalogid': 'site/catalog',
              'logallsearches': false,
            },
          ),
          snapshotsProvider.overrideWith(
            (ref) async => <Map<String, dynamic>>[
              {'name': '2026-12-03-11-58-45', 'shards': '5'},
              {'name': '2026-12-02-09-00-00', 'shards': '5'},
            ],
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.dark(),
          home: const Scaffold(body: ServerPage()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('View snapshots'));
    await tester.pumpAndSettle();

    expect(find.text('Snapshots'), findsOneWidget);
    expect(find.text('2026-12-03-11-58-45'), findsOneWidget);
    expect(find.text('2026-12-02-09-00-00'), findsOneWidget);
    expect(find.text('Restore'), findsNWidgets(2));
  });
}
