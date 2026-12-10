import 'package:belnet_mobile/node_provider.dart';
import 'package:belnet_mobile/src/map/route_snapshot.dart';
import 'package:belnet_mobile/src/map/vpn_map_provider.dart';
import 'package:belnet_mobile/src/model/theme_set_provider.dart';
import 'package:belnet_mobile/src/providers/introstate_provider.dart';
import 'package:belnet_mobile/src/providers/ip_provider.dart';
import 'package:belnet_mobile/src/providers/loader_provider.dart';
import 'package:belnet_mobile/src/screens/hops_screen.dart';
import 'package:belnet_mobile/src/vpn_controller.dart' show ConnectionStatus;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'map/route_snapshot_test.dart' show dumpStatus, path, testDb;

void main() {
  testWidgets('Hops screen lists the live paths while connected',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('belnet_lib_method_channel'),
      (call) async => call.method == 'isRunning' ? false : null,
    );
    final routes = RouteSnapshot.fromStatus(
      dumpStatus(
        paths: [
          path('established', [('g1aaaaaaaaaaaaaaaa', '5.1.1.1')]),
        ],
        remoteSessions: [
          {
            'readyToSend': true,
            'paths': [
              path('established', [
                ('a8c2c3dddddddddd0718', '::ffff:103.16.28.4'),
                ('b2b2b2eeeeeeeeee1234', '185.22.11.90'),
                ('c3c3c3ffffffffffcdef', '51.75.60.12'),
              ]),
            ],
          },
        ],
      ),
      db: testDb(),
    );
    final loader = LoaderVideoProvider();
    final map = VpnMapProvider(
      loader: loader,
      nodes: NodeProvider(),
      ip: IpProvider(),
      intro: IntroStateProvider(),
      statusStream: () => const Stream.empty(),
      routeStatus: () async => null,
      ipCountryDb: () async => testDb(),
    );
    final app = AppModel();

    Future<void> pumpScreen() => tester.pumpWidget(MultiProvider(
          providers: [
            ChangeNotifierProvider<VpnMapProvider>.value(value: map),
            ChangeNotifierProvider<NodeProvider>(create: (_) => NodeProvider()),
            ChangeNotifierProvider<AppModel>.value(value: app),
          ],
          child: MaterialApp(
            home: Scaffold(body: HopsScreen(reader: () async => routes)),
          ),
        ));

    // Not connected.
    await pumpScreen();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Not connected'), findsOneWidget);

    // Connected: paths appear.
    loader.setConnectionStatus(ConnectionStatus.CONNECTED);
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Paths built'), findsOneWidget);
    expect(find.text('Path 1'), findsOneWidget);
    expect(find.text('Active'), findsOneWidget);
    expect(find.text('Standby'), findsOneWidget);
    expect(find.text('103.16.28.4'), findsOneWidget); // ::ffff: stripped
    expect(find.text('exit.bdx'), findsOneWidget);
    expect(find.textContaining('a8c2c3_0718'), findsOneWidget);
    expect(find.textContaining('Traffic uses the Active path'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    map.dispose();
  });
}
