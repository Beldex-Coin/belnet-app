import 'dart:async';

import 'package:belnet_lib/belnet_lib.dart';
import 'package:belnet_mobile/node_provider.dart';
import 'package:belnet_mobile/src/map/ip_country_db.dart';
import 'package:belnet_mobile/src/map/route_snapshot.dart';
import 'package:belnet_mobile/src/map/vpn_home_style.dart';
import 'package:belnet_mobile/src/map/vpn_map_provider.dart';
import 'package:belnet_mobile/src/model/theme_set_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:provider/provider.dart';
import 'package:belnet_mobile/src/utils/l10n.dart';

/// Reads the daemon's live onion paths (DumpStatus), off the UI isolate.
/// Returns null when the daemon is not running or the read fails.
Future<RouteSnapshot?> readLiveRoutes() async {
  final raw = await BelnetLib.getStatusJson();
  if (raw == null || raw.isEmpty) return null;
  final pruned = await compute(pruneRouteStatus, raw);
  if (pruned == null) return null;
  IpCountryDb? db;
  try {
    db = await IpCountryDb.load();
  } catch (_) {
    db = null; // hops are listed without a country
  }
  return RouteSnapshot.fromStatus(pruned, db: db);
}

/// Settings > Hops: the masternodes the tunnel is routed through, read
/// live from BelNet every 2 s while connecting or connected.
class HopsScreen extends StatefulWidget {
  const HopsScreen({super.key, this.reader = readLiveRoutes});

  /// Source of the live routes (injectable for tests).
  final Future<RouteSnapshot?> Function() reader;

  @override
  State<HopsScreen> createState() => _HopsScreenState();
}

class _HopsScreenState extends State<HopsScreen> with WidgetsBindingObserver {
  static const _interval = Duration(seconds: 2);

  RouteSnapshot? _routes;
  DateTime? _updatedAt;
  bool _loading = false;
  bool _failed = false;
  Timer? _timer;
  Timer? _clock; // keeps "updated 5 s ago" current

  /// Paths opened / closed by the user (by position). Others: the active
  /// path is open, the rest closed.
  final Map<int, bool> _open = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _start();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _stop();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _start();
    } else if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      _stop(); // no polling in the background
    }
  }

  void _start() {
    _timer ??= Timer.periodic(_interval, (_) => _refresh());
    _clock ??= Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && _updatedAt != null) setState(() {});
    });
    unawaited(_refresh());
  }

  void _stop() {
    _timer?.cancel();
    _timer = null;
    _clock?.cancel();
    _clock = null;
  }

  Future<void> _refresh() async {
    if (_loading || !mounted) return;
    final map = context.read<VpnMapProvider>();
    if (!map.tunnelActive) {
      // Not connected: nothing to read.
      if (_routes != null || _failed) {
        setState(() {
          _routes = null;
          _failed = false;
        });
      }
      return;
    }
    _loading = true;
    try {
      final routes = await widget.reader();
      if (!mounted) return;
      setState(() {
        _failed = routes == null;
        if (routes != null) {
          _routes = routes;
          _updatedAt = DateTime.now();
        }
      });
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    } finally {
      _loading = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final dark = Provider.of<AppModel>(context).darkTheme;
    final s = VpnHomeStyle.of(dark);
    final map = context.watch<VpnMapProvider>();
    final nodes = context.watch<NodeProvider>();
    final exitName = nodes.selectedExitNodeName ?? 'exit.bdx';
    final routes = _routes;
    final active = map.tunnelActive;
    final t = context.l10n;

    final children = <Widget>[];
    if (!active) {
      children.add(_Message(
        style: s,
        icon: Icons.alt_route_rounded,
        title: t.hopsNotConnectedTitle,
        text: t.hopsNotConnectedText,
      ));
    } else if (routes == null || routes.paths.isEmpty) {
      children.add(_Message(
        style: s,
        icon: Icons.alt_route_rounded,
        title: map.phase == VpnMapPhase.connecting
            ? t.hopsFindingMasternodes
            : (_failed ? t.hopsRoutesUnavailable : t.hopsReadingRoutes),
        text: _failed ? t.hopsNotReported : t.hopsPathsAppear,
        busy: !_failed,
      ));
    } else {
      children.add(_Summary(style: s, routes: routes));
      final since = _updatedAt == null
          ? null
          : DateTime.now().difference(_updatedAt!).inSeconds;
      final updated = since == null
          ? ''
          : (since < 3
              ? ' · ${t.hopsUpdatedJustNow}'
              : ' · ${t.hopsUpdatedSecondsAgo(since)}');
      children.add(Padding(
        padding: const EdgeInsets.fromLTRB(2, 10, 2, 10),
        child: Text(
          '${t.hopsTrafficUsesActive}$updated · ${t.hopsPullToRefresh}',
          style: s.body(size: 10.5, color: s.textMuted),
        ),
      ));
      var n = 0;
      for (final path in routes.paths) {
        n++;
        final i = n;
        final expanded = _open[i] ?? path.active;
        if (n > 1) children.add(const SizedBox(height: 10));
        children.add(_PathCard(
          style: s,
          index: i,
          path: path,
          exitName: exitName,
          expanded: expanded,
          onToggle: () => setState(() => _open[i] = !expanded),
        ));
      }
    }

    return RefreshIndicator(
      color: s.green,
      onRefresh: _refresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(10, 6, 10, 40),
        children: children,
      ),
    );
  }
}

// ---------------------------------------------------------------------
// Pieces (design: Settings > Hops, dark and light)

/// Colours of the Hops design on top of [VpnHomeStyle].
@immutable
class _HopsColors {
  const _HopsColors._({
    required this.tile,
    required this.card,
    required this.cardBorder,
    required this.activeCard,
    required this.activeBorder,
    required this.tag,
    required this.tagBorder,
    required this.tagText,
    required this.line,
  });

  factory _HopsColors.of(bool dark) => dark
      ? const _HopsColors._(
          tile: Color(0xFF1C1C1C),
          card: Color(0xFF1A1A1A),
          cardBorder: Color(0xFF2B2B2B),
          activeCard: Color(0xF0101010),
          activeBorder: Color(0xFF00A800),
          tag: Color(0xFF151515),
          tagBorder: Color(0xFF3A3A3A),
          tagText: Color(0xFFB5B5B5),
          line: Color(0xFF5A5A5A),
        )
      : const _HopsColors._(
          tile: Color(0xFFDDDDDD),
          card: Color(0xFFDCDCDC),
          cardBorder: Color(0xFFCFCFCF),
          activeCard: Color(0xEEEFEFEF),
          activeBorder: Color(0xFF8FD98F),
          tag: Color(0xFFF6F6F6),
          tagBorder: Color(0xFFBDBDBD),
          tagText: Color(0xFF3A3A3A),
          line: Color(0xFFB0B0B0),
        );

  final Color tile;
  final Color card;
  final Color cardBorder;
  final Color activeCard;
  final Color activeBorder;
  final Color tag;
  final Color tagBorder;
  final Color tagText;
  final Color line;
}

BoxDecoration _cardDecoration(VpnHomeStyle s) => BoxDecoration(
      color: _HopsColors.of(s.dark).card,
      borderRadius: BorderRadius.circular(2),
      border: Border.all(color: _HopsColors.of(s.dark).cardBorder),
    );

/// "● LIVE" badge at the right of the Hops header (shown while
/// connecting or connected, when paths are read live).
class HopsLiveBadge extends StatelessWidget {
  const HopsLiveBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = Provider.of<AppModel>(context).darkTheme;
    final map = context.watch<VpnMapProvider>();
    if (!map.tunnelActive) return const SizedBox.shrink();
    final s = VpnHomeStyle.of(dark);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: dark ? const Color(0xFF0E1A0E) : const Color(0xFFE6F6E6),
        borderRadius: BorderRadius.circular(2),
        border: Border.all(color: s.green.withOpacity(0.8)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: s.green, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(context.l10n.hopsLiveBadge,
              style: s.mono(size: 10.5, color: s.green)
                  .copyWith(letterSpacing: 1.2, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

/// Three tiles: paths built · ready · hops each.
class _Summary extends StatelessWidget {
  const _Summary({required this.style, required this.routes});

  final VpnHomeStyle style;
  final RouteSnapshot routes;

  @override
  Widget build(BuildContext context) {
    final s = style;
    final c = _HopsColors.of(s.dark);
    final paths = routes.paths;
    final ready = paths.where((p) => p.established).length;
    final counts = paths.map((p) => p.hops.length).toSet();
    final hops = counts.length == 1
        ? '${counts.first}'
        : '${counts.reduce((a, b) => a < b ? a : b)}–'
            '${counts.reduce((a, b) => a > b ? a : b)}';

    Widget tile(String value, String label, {Color? color}) => Expanded(
          child: Container(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
            color: c.tile,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value,
                    maxLines: 1,
                    style: s.body(
                        size: 22, weight: FontWeight.w500, color: color)),
                const SizedBox(height: 2),
                Text(label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: s.body(size: 11, color: s.textMuted)),
              ],
            ),
          ),
        );

    return Row(
      children: [
        tile('${paths.length}', context.l10n.hopsPathsBuilt),
        const SizedBox(width: 8),
        tile('$ready', context.l10n.hopsReady, color: s.green),
        const SizedBox(width: 8),
        tile(hops,
            counts.length == 1
                ? context.l10n.hopsHopsEach
                : context.l10n.settingsHops),
      ],
    );
  }
}

/// Small bordered tag: country name next to an IP, or a country code in
/// a collapsed path.
class _Tag extends StatelessWidget {
  const _Tag(this.text, {required this.style});

  final String text;
  final VpnHomeStyle style;

  @override
  Widget build(BuildContext context) {
    final c = _HopsColors.of(style.dark);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
      decoration: BoxDecoration(
        color: c.tag,
        border: Border.all(color: c.tagBorder, width: 0.8),
      ),
      child: Text(text, style: style.mono(size: 9.5, color: c.tagText)),
    );
  }
}

class _StateChip extends StatelessWidget {
  const _StateChip({required this.style, required this.path});

  final VpnHomeStyle style;
  final RoutePath path;

  @override
  Widget build(BuildContext context) {
    final s = style;
    final c = _HopsColors.of(s.dark);
    if (path.active) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 1),
        decoration: BoxDecoration(
          color: s.green.withOpacity(0.12),
          border: Border.all(color: s.green.withOpacity(0.8)),
        ),
        child: Text(context.l10n.hopsActive,
            style: s.body(size: 11, color: s.green, weight: FontWeight.w600)),
      );
    }
    final building = !path.established;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 1),
      decoration: BoxDecoration(
        color: c.tag,
        border: Border.all(
            color: building ? s.amber.withOpacity(0.7) : c.tagBorder),
      ),
      child: Text(
          building ? context.l10n.hopsBuilding : context.l10n.hopsStandby,
          style: s.body(size: 11, color: building ? s.amber : s.text)),
    );
  }
}

class _PathCard extends StatelessWidget {
  const _PathCard({
    required this.style,
    required this.index,
    required this.path,
    required this.exitName,
    required this.expanded,
    required this.onToggle,
  });

  final VpnHomeStyle style;
  final int index;
  final RoutePath path;
  final String exitName;
  final bool expanded;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final s = style;
    final c = _HopsColors.of(s.dark);
    final accent = path.active ? s.green : s.textMuted;

    final header = InkWell(
      onTap: onToggle,
      child: Padding(
        padding: EdgeInsets.fromLTRB(12, 12, 8, expanded ? 6 : 12),
        child: Row(
          children: [
            Text(context.l10n.hopsPath(index),
                style: s.body(size: 15, weight: FontWeight.w500)),
            const SizedBox(width: 8),
            _StateChip(style: s, path: path),
            const SizedBox(width: 8),
            Expanded(
              child: expanded
                  ? Align(
                      alignment: Alignment.centerRight,
                      child: Text(path.status,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: s.mono(size: 10.5)),
                    )
                  : Align(
                      alignment: Alignment.centerLeft,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: _CountryTrail(style: s, path: path),
                      ),
                    ),
            ),
            const SizedBox(width: 4),
            Icon(
                expanded
                    ? Icons.keyboard_arrow_up_rounded
                    : Icons.keyboard_arrow_down_rounded,
                size: 20,
                color: s.text),
          ],
        ),
      ),
    );

    final t = context.l10n;
    final rows = <_TimelineRow>[
      _TimelineRow(
        end: true,
        title: t.hopsYourDevice,
        subtitle: t.hopsTrafficEnters,
      ),
      for (var i = 0; i < path.hops.length; i++)
        _TimelineRow(
          end: false,
          title: path.hops[i].ip == null
              ? t.hopsAddressNotReported
              : _displayIp(path.hops[i].ip!),
          mono: path.hops[i].ip != null,
          tag: path.hops[i].country?.name,
          // Router id stays as it is (not translated).
          subtitle:
              '${t.hopsRelay(i + 1)} · ${_shortRouter(path.hops[i].router)}',
          monoSubtitle: true,
        ),
      path.toExit
          ? _TimelineRow(
              end: true,
              title: exitName,
              subtitle: t.hopsExitNodeSubtitle,
            )
          : _TimelineRow(
              end: true,
              title: t.hopsBelnetNetwork,
              subtitle: t.hopsPathEndSubtitle,
            ),
    ];

    return Container(
      decoration: BoxDecoration(
        color: path.active && expanded ? c.activeCard : c.card,
        borderRadius: BorderRadius.circular(2),
        border: Border.all(
            color: path.active ? c.activeBorder : c.cardBorder,
            width: path.active ? 1 : 0.8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          header,
          if (expanded)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 6, 12, 2),
              child: Column(
                children: [
                  for (var i = 0; i < rows.length; i++)
                    _Timeline(
                      style: s,
                      row: rows[i],
                      first: i == 0,
                      last: i == rows.length - 1,
                      accent: accent,
                      // Green from the device into the first relay and
                      // from the last relay out to the exit (design).
                      lineAbove: i == 1 || i == rows.length - 1
                          ? accent
                          : c.line,
                      lineBelow: i == 0 || i == rows.length - 2
                          ? accent
                          : c.line,
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  /// "::ffff:1.2.3.4" -> "1.2.3.4"; anything else unchanged.
  static String _displayIp(String ip) {
    final lower = ip.toLowerCase();
    if (lower.startsWith('::ffff:') && lower.contains('.')) {
      return ip.substring(7);
    }
    return ip;
  }

  /// "a8c2c3…0718"-style short router id.
  static String _shortRouter(String router) => router.length <= 12
      ? router
      : '${router.substring(0, 6)}_${router.substring(router.length - 4)}';
}

/// "DE – NL – FI – SE": country codes of a collapsed path's relays.
class _CountryTrail extends StatelessWidget {
  const _CountryTrail({required this.style, required this.path});

  final VpnHomeStyle style;
  final RoutePath path;

  @override
  Widget build(BuildContext context) {
    final s = style;
    final c = _HopsColors.of(s.dark);
    final children = <Widget>[];
    for (var i = 0; i < path.hops.length; i++) {
      if (i > 0) {
        children.add(Container(
          width: 8,
          height: 1,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          color: c.line,
        ));
      }
      children.add(_Tag(path.hops[i].country?.code ?? '··', style: s));
    }
    return Row(mainAxisSize: MainAxisSize.min, children: children);
  }
}

@immutable
class _TimelineRow {
  const _TimelineRow({
    required this.end,
    required this.title,
    required this.subtitle,
    this.mono = false,
    this.monoSubtitle = false,
    this.tag,
  });

  /// Your device / exit (filled dot) rather than a relay (hollow dot).
  final bool end;
  final String title;
  final String subtitle;
  final bool mono;
  final bool monoSubtitle;

  /// Country shown in a tag after the title.
  final String? tag;
}

class _Timeline extends StatelessWidget {
  const _Timeline({
    required this.style,
    required this.row,
    required this.first,
    required this.last,
    required this.accent,
    required this.lineAbove,
    required this.lineBelow,
  });

  final VpnHomeStyle style;
  final _TimelineRow row;
  final bool first;
  final bool last;
  final Color accent;
  final Color lineAbove;
  final Color lineBelow;

  static const double _dotTop = 4;

  @override
  Widget build(BuildContext context) {
    final s = style;
    final c = _HopsColors.of(s.dark);
    final dot = row.end ? 12.0 : 10.0;
    final centre = _dotTop + 12 / 2;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 18,
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                if (!first)
                  Positioned(
                    top: 0,
                    height: centre,
                    child: Container(width: 1.6, color: lineAbove),
                  ),
                if (!last)
                  Positioned(
                    top: centre,
                    bottom: 0,
                    child: Container(width: 1.6, color: lineBelow),
                  ),
                Positioned(
                  top: _dotTop + (12 - dot) / 2,
                  child: Container(
                    width: dot,
                    height: dot,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: row.end ? accent : c.card,
                      border: Border.all(
                          // Relays: grey ring; the last relay (green line
                          // out to the exit) gets the accent ring.
                          color: row.end || lineBelow == accent
                              ? accent
                              : c.line,
                          width: 1.6),
                      boxShadow: row.end && accent == s.green
                          ? [
                              BoxShadow(
                                  color: s.green.withOpacity(0.35),
                                  blurRadius: 6)
                            ]
                          : null,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          row.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: row.mono
                              ? s.mono(size: 13.5, color: s.text)
                              : s.body(size: 14, weight: FontWeight.w500),
                        ),
                      ),
                      if (row.tag != null) ...[
                        const SizedBox(width: 8),
                        _Tag(row.tag!, style: s),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    row.subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: row.monoSubtitle
                        ? s.mono(size: 10.5)
                        : s.body(size: 11, color: s.textMuted),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({
    required this.style,
    required this.icon,
    required this.title,
    required this.text,
    this.busy = false,
  });

  final VpnHomeStyle style;
  final IconData icon;
  final String title;
  final String text;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final s = style;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
      decoration: _cardDecoration(s),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          busy
              ? SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                      strokeWidth: 1.8, color: s.green),
                )
              : Icon(icon, size: 18, color: s.textMuted),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: s.body(size: 14, weight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(text, style: s.body(size: 11.5, color: s.textMuted)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Row in Settings > Privacy & Protection that opens the Hops screen.
class HopsSettingsRow extends StatelessWidget {
  const HopsSettingsRow({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Provider.of<AppModel>(context).darkTheme;
    final map = context.watch<VpnMapProvider>();
    final s = VpnHomeStyle.of(dark);
    // Design: "● Live" in green, the rest in the same grey as the
    // Ad Blocker row ("On · 186 blocked this session").
    final live = map.phase == VpnMapPhase.connected ||
        map.phase == VpnMapPhase.connecting;
    final green = dark ? s.green : const Color(0xff00B400);
    final grey = dark ? const Color(0xff8D8D8D) : const Color(0xff6B6B6B);
    final detail = switch (map.phase) {
      VpnMapPhase.connected => ' · ${context.l10n.hopsSeePaths}',
      VpnMapPhase.connecting => ' · ${context.l10n.hopsPathsBeingBuilt}',
      _ => context.l10n.settingsHopsDescription,
    };
    return GestureDetector(
      onTap: onTap,
      child: GlassContainer.clearGlass(
        height: 60,
        width: double.infinity,
        blur: 20.0,
        color: dark
            ? Colors.grey.shade600.withOpacity(0.06)
            : Colors.grey.withOpacity(0.2),
        borderColor: Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          children: [
            Icon(Icons.alt_route_rounded,
                size: 22, color: dark ? Colors.white : const Color(0xff222222)),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(context.l10n.settingsHops,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontFamily: 'Poppins', fontSize: 14)),
                  Text.rich(
                    TextSpan(children: [
                      if (live) ...[
                        WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: Container(
                            width: 6,
                            height: 6,
                            margin: const EdgeInsets.only(right: 4),
                            decoration: BoxDecoration(
                                color: green, shape: BoxShape.circle),
                          ),
                        ),
                        TextSpan(
                            text: context.l10n.hopsLive,
                            style: TextStyle(color: green)),
                      ],
                      TextSpan(text: detail),
                    ]),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontFamily: 'Poppins', fontSize: 12, color: grey),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded,
                color: dark ? Colors.white : const Color(0xff4D4D4D)),
          ],
        ),
      ),
    );
  }
}
