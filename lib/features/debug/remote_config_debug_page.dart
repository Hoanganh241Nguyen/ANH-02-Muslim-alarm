import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/material.dart';

import '../../core/services/remote_config_service.dart';
import '../../injection_container.dart';
import '../../core/widgets/app_icon.dart';
import '../../core/widgets/base_app_bar.dart';

/// Debug builds only (opened from Settings): every Remote Config key the app
/// reads, the value it gets and where it comes from, to check that what is
/// set on the Firebase console actually reaches the app.
class RemoteConfigDebugPage extends StatefulWidget {
  const RemoteConfigDebugPage({super.key});

  @override
  State<RemoteConfigDebugPage> createState() => _RemoteConfigDebugPageState();
}

enum _KeyState {
  /// On the console and read by the app.
  remote('Remote', Color(0xFF2E7D32)),

  /// Read by the app but missing on the console: the app's default is used.
  missing('Default', Color(0xFFE65100)),

  /// On the console but no code reads it.
  unused('Unused', Color(0xFF616161));

  const _KeyState(this.label, this.color);
  final String label;
  final Color color;
}

class _Row {
  const _Row(this.key, this.value, this.state, this.appDefault);
  final String key;
  final String value;
  final _KeyState state;
  final Object? appDefault;
}

class _RemoteConfigDebugPageState extends State<RemoteConfigDebugPage> {
  final _rc = sl<RemoteConfigService>();
  String _query = '';
  _KeyState? _filter;
  bool _refreshing = false;
  String? _message;

  List<_Row> _rows() {
    final values = _rc.allValues;
    final keys = {...RemoteConfigService.defaults.keys, ...values.keys}.toList()
      ..sort();
    return [
      for (final key in keys)
        _Row(
          key,
          values[key]?.asString() ?? '',
          !RemoteConfigService.defaults.containsKey(key)
              ? _KeyState.unused
              : values[key]?.source == ValueSource.valueRemote
              ? _KeyState.remote
              : _KeyState.missing,
          RemoteConfigService.defaults[key],
        ),
    ];
  }

  Future<void> _refresh() async {
    setState(() {
      _refreshing = true;
      _message = null;
    });
    try {
      final activated = await _rc.refresh();
      _message = activated ? 'Fetched new values' : 'No new values';
    } catch (e) {
      _message = 'Fetch failed: $e';
    }
    if (mounted) setState(() => _refreshing = false);
  }

  @override
  Widget build(BuildContext context) {
    final all = _rows();
    final counts = {
      for (final s in _KeyState.values)
        s: all.where((r) => r.state == s).length,
    };
    final q = _query.trim().toLowerCase();
    final rows = all
        .where((r) => _filter == null || r.state == _filter)
        .where((r) => q.isEmpty || r.key.contains(q))
        .toList();

    return Scaffold(
      appBar: AppBar(
        leadingWidth: AppBackButton.barWidth,
        leading: const AppBackButton(),
        title: const Text('Remote Config (debug)'),
        actions: [
          IconButton(
            tooltip: 'Fetch now',
            onPressed: _refreshing ? null : _refresh,
            icon: _refreshing
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const AppIcon(Icons.refresh),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Text(
                'Last fetch: ${_rc.lastFetchTime}  '
                'Status: ${_rc.lastFetchStatus.name}'
                '${_message == null ? '' : '\n$_message'}\n'
                'Debug builds show every ad whatever the *_on_off values '
                'say; release builds follow them.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  _chip('All ${all.length}', null),
                  for (final s in _KeyState.values)
                    _chip('${s.label} ${counts[s]}', s),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: TextField(
                decoration: const InputDecoration(
                  isDense: true,
                  prefixIcon: AppIcon(Icons.search),
                  hintText: 'Filter keys',
                ),
                onChanged: (v) => setState(() => _query = v),
              ),
            ),
            Expanded(
              child: ListView.separated(
                itemCount: rows.length,
                separatorBuilder: (_, _) => const Divider(height: 1),
                itemBuilder: (context, i) => _tile(context, rows[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip(String label, _KeyState? state) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 4),
    child: ChoiceChip(
      label: Text(label),
      selected: _filter == state,
      onSelected: (_) => setState(() => _filter = state),
    ),
  );

  Widget _tile(BuildContext context, _Row row) {
    final changed =
        row.state == _KeyState.remote && '${row.appDefault}' != row.value;
    return ListTile(
      dense: true,
      title: Text(
        row.key,
        style: const TextStyle(fontFamily: 'monospace', fontSize: 13),
      ),
      subtitle: row.state == _KeyState.unused
          ? const Text('On the console, not read by the app')
          : Text(
              'app default: ${row.appDefault}'
              '${changed ? '  (overridden)' : ''}',
            ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            row.value,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: row.value == 'false' ? Colors.redAccent : null,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: row.state.color.withValues(alpha: .15),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              row.state.label,
              style: TextStyle(color: row.state.color, fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }
}
