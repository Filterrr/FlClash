import 'package:fl_clash/clash/clash.dart';
import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/services/automation_service.dart';
import 'package:fl_clash/services/profile_snapshot.dart';
import 'package:fl_clash/state.dart';
import 'package:flutter/material.dart';

/// 自动化设置:定时测速 / 优选 / 网络变化触发 / 配置回滚。
///
/// 文案暂未接入 arb,理由同诊断页 —— 先让功能跑起来,文案稳定后再补。
class AutomationFragment extends StatefulWidget {
  const AutomationFragment({super.key});

  @override
  State<AutomationFragment> createState() => _AutomationFragmentState();
}

class _AutomationFragmentState extends State<AutomationFragment> {
  AutomationConfig _config = AutomationConfig();
  List<String> _groups = [];
  bool _loading = true;
  bool _testing = false;
  DateTime? _snapshotTime;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    await automationService.load();
    List<String> groups = [];
    try {
      final proxies = await clashCore.getProxiesGroups();
      groups = proxies
          .where((e) => e.hidden != true && e.type == GroupType.Selector)
          .map((e) => e.name)
          .toList();
    } catch (_) {}
    final profileId = globalState.appController.config.currentProfileId;
    final time = profileId == null
        ? null
        : await ProfileSnapshotService.snapshotTime(profileId);
    if (!mounted) return;
    setState(() {
      _config = automationService.config;
      _groups = groups;
      _snapshotTime = time;
      _loading = false;
    });
  }

  Future<void> _persist() async {
    await automationService.apply();
    if (!mounted) return;
    setState(() => _config = automationService.config);
  }

  String _formatTime(DateTime? time) {
    if (time == null) return appLocalizations.noSnapshot;
    String two(int v) => v.toString().padLeft(2, '0');
    return '${time.year}-${two(time.month)}-${two(time.day)} '
        '${two(time.hour)}:${two(time.minute)}';
  }

  Widget _sectionCard(String title, List<Widget> children) {
    return Card(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      color: Theme.of(context).colorScheme.surfaceContainerLow,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
          ...children,
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    final colorScheme = Theme.of(context).colorScheme;
    return ListView(
      padding: const EdgeInsets.only(top: 4, bottom: 24),
      children: [
        _sectionCard(appLocalizations.autoTestSection, [
          SwitchListTile(
            title: Text(appLocalizations.autoTestEnable),
            subtitle: Text(appLocalizations.autoTestEnableDesc),
            value: _config.autoTestEnabled,
            onChanged: (value) {
              _config.autoTestEnabled = value;
              _persist();
            },
          ),
          if (_config.autoTestEnabled) ...[
            ListTile(
              title: Text(appLocalizations.testInterval),
              subtitle: Slider(
                min: 1,
                max: 120,
                divisions: 119,
                value: _config.intervalMinutes
                    .clamp(1, 120)
                    .toDouble(),
                label:
                    '${_config.intervalMinutes} ${appLocalizations.minutes}',
                onChanged: (value) {
                  setState(() => _config.intervalMinutes = value.round());
                },
                onChangeEnd: (_) => _persist(),
              ),
              trailing: Text(
                '${_config.intervalMinutes} ${appLocalizations.minutesShort}',
              ),
            ),
            ListTile(
              title: Text(appLocalizations.targetGroup),
              subtitle: Text(
                _config.groupName ?? appLocalizations.targetGroupNone,
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: _groups.isEmpty
                  ? null
                  : () async {
                      final selected = await showModalBottomSheet<String>(
                        context: context,
                        showDragHandle: true,
                        builder: (_) => SafeArea(
                          child: ListView(
                            shrinkWrap: true,
                            children: [
                              ListTile(
                                title: Text(
                                  appLocalizations.allSelectorGroups,
                                ),
                                onTap: () => Navigator.of(context).pop(''),
                              ),
                              for (final name in _groups)
                                ListTile(
                                  title: Text(name),
                                  onTap: () => Navigator.of(context).pop(name),
                                ),
                            ],
                          ),
                        ),
                      );
                      if (selected == null) return;
                      _config.groupName =
                          selected.isEmpty ? null : selected;
                      await _persist();
                    },
            ),
            SwitchListTile(
              title: Text(appLocalizations.autoSwitchFastest),
              subtitle: Text(
                appLocalizations.autoSwitchFastestDesc(_config.switchStreak),
              ),
              value: _config.autoSwitch,
              onChanged: (value) {
                _config.autoSwitch = value;
                _persist();
              },
            ),
          ],
        ]),
        _sectionCard(appLocalizations.networkChangeSection, [
          SwitchListTile(
            title: Text(appLocalizations.retestOnNetworkChange),
            subtitle: Text(appLocalizations.retestOnNetworkChangeDesc),
            value: _config.triggerOnNetworkChange,
            onChanged: (value) {
              _config.triggerOnNetworkChange = value;
              _persist();
            },
          ),
        ]),
        _sectionCard(appLocalizations.runNowSection, [
          ListTile(
            leading: const Icon(Icons.speed),
            title: Text(appLocalizations.testOnce),
            subtitle: Text(appLocalizations.testOnceDesc),
            trailing: _testing
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : null,
            onTap: _testing
                ? null
                : () async {
                    setState(() => _testing = true);
                    final delays = await automationService.testOnce();
                    if (!context.mounted) return;
                    setState(() => _testing = false);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          appLocalizations.testDoneCount(delays.length),
                        ),
                      ),
                    );
                  },
          ),
        ]),
        _sectionCard(appLocalizations.rollbackSection, [
          ListTile(
            leading: const Icon(Icons.history),
            title: Text(appLocalizations.profileSnapshot),
            subtitle: Text(
              appLocalizations.snapshotKeptAt(_formatTime(_snapshotTime)),
            ),
          ),
          ListTile(
            leading: Icon(Icons.restore, color: colorScheme.primary),
            title: Text(appLocalizations.restorePreviousProfile),
            subtitle: Text(appLocalizations.restorePreviousProfileDesc),
            onTap: _snapshotTime == null
                ? null
                : () async {
                    final profileId =
                        globalState.appController.config.currentProfileId;
                    if (profileId == null) return;
                    final confirmed = await showDialog<bool>(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: Text(appLocalizations.restoreConfirmTitle),
                        content: Text(appLocalizations.restoreConfirmDesc),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(false),
                            child: Text(appLocalizations.cancel),
                          ),
                          FilledButton(
                            onPressed: () => Navigator.of(context).pop(true),
                            child: Text(appLocalizations.restore),
                          ),
                        ],
                      ),
                    );
                    if (confirmed != true) return;
                    final ok = await ProfileSnapshotService.restore(profileId);
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          ok
                              ? appLocalizations.restoreSuccess
                              : appLocalizations.restoreFailed,
                        ),
                      ),
                    );
                  },
          ),
        ]),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: Text(
            appLocalizations.automationTip,
            style: TextStyle(
              fontSize: 12,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}
