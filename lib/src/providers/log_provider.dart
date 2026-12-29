import 'dart:async';

import 'package:belnet_lib/belnet_lib.dart';
import 'package:flutter/material.dart';

class LogEntry {
  final DateTime timestamp;
  final String message;

  /// Daemon log tag ("BelnetDaemon", "BelnetAdBlocker", ...), shown as
  /// "[BelnetDaemon]" above the message; null for the app's own lines.
  final String? tag;

  LogEntry(this.timestamp, this.message, {this.tag});

  bool get fromDaemon => tag != null;
}

class LogProvider with ChangeNotifier {
  LogProvider() {
    _listenToDaemon();
  }

  /// Oldest lines are dropped past this, so a chatty daemon can't grow the
  /// list (and the Logs view) without limit.
  static const int maxEntries = 2000;

  final List<LogEntry> _logs = [];
  StreamSubscription<DaemonLogLine>? _daemonSub;

  /// Logs start empty at launch: daemon lines are only kept from the
  /// first connection step on (the app's first addLog, e.g. "Checking for
  /// connectivity"). Startup lines (Ad Blocker list loading, service
  /// start-up, network callbacks) and the replayed backlog before that
  /// are dropped.
  DateTime? _since;

  List<LogEntry> get logs => _logs;

  /// Connection steps written by the app ("Checking for connectivity",
  /// "Exit node set by Daemon: …"), listed without a tag as in the design.
  void addLog(String message) {
    final now = DateTime.now();
    // Small margin: the daemon may log the same moment the app does.
    _since ??= now.subtract(const Duration(milliseconds: 500));
    _add(LogEntry(now, message));
  }

  void _add(LogEntry entry) {
    _logs.add(entry);
    if (_logs.length > maxEntries) {
      _logs.removeRange(0, _logs.length - maxEntries);
    }
    notifyListeners();
  }

  /// Daemon log lines (BelNet's own log) shown with the app's logs.
  void _listenToDaemon() {
    try {
      _daemonSub = BelnetLib.daemonLogStream.listen(
        (line) {
          final since = _since;
          if (since == null || line.time.isBefore(since)) return;
          _add(LogEntry(line.time, line.message, tag: line.tag));
        },
        onError: (_) {}, // logcat not readable: app logs only
      );
    } catch (_) {}
  }

  void clearLogs() {
    _logs.clear();
    notifyListeners();
  }

  /// "13:25:44.358"
  static String clock(DateTime t) {
    String two(int v) => v.toString().padLeft(2, '0');
    return '${two(t.hour)}:${two(t.minute)}:${two(t.second)}.'
        '${t.millisecond.toString().padLeft(3, '0')}';
  }

  /// Text for Copy: "13:25:44.358 [BelnetDaemon] Connected timer started".
  String getAllLogs() {
    return _logs
        .map((log) => '${clock(log.timestamp)} '
            '${log.tag != null ? '[${log.tag}] ' : ''}${log.message}')
        .join('\n');
  }

  @override
  void dispose() {
    _daemonSub?.cancel();
    super.dispose();
  }
}
