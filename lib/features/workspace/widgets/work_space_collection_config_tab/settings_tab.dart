part of 'work_space_config_tabs.dart';

class _SettingsTab extends StatefulWidget {
  const _SettingsTab();

  @override
  State<_SettingsTab> createState() => _SettingsTabState();
}

class _SettingsTabState extends State<_SettingsTab> {
  bool _followRedirects = true;
  bool _verifySsl = true;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(Spacing.v16px1remSpacing05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Request settings',
            style: TypeScale.heading03.copyWith(color: tokens.textPrimary),
          ),
          const SizedBox(height: Spacing.v16px1remSpacing05),
          _ToggleSetting(
            label: 'Follow HTTP redirects',
            value: _followRedirects,
            onToggle: (value) => setState(() => _followRedirects = value),
          ),
          _ToggleSetting(
            label: 'Enable SSL certificate verification',
            value: _verifySsl,
            onToggle: (value) => setState(() => _verifySsl = value),
          ),
          const SizedBox(height: Spacing.v8px05remSpacing03),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Request timeout',
                  style: TypeScale.bodyCompact01.copyWith(
                    color: tokens.textPrimary,
                  ),
                ),
              ),
              Text(
                '30000 ms',
                style: TypeScale.bodyCompact01.copyWith(
                  color: tokens.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

