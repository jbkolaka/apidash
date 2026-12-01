part of '../work_space_config_tabs.dart';

extension AuthShared on _AuthTabState {
  Widget _credentialFieldRow({
    required AppThemeTokens tokens,
    required String keyPrefix,
    required String label,
    required String value,
    required ValueChanged<String> onChanged,
    String? hint,
    bool obscureText = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 1,
          child: Text(
            label,
            style: TypeScale.label01.copyWith(color: tokens.textSecondary),
          ),
        ),
        const SizedBox(width: Spacing.v8px05remSpacing03),
        Expanded(
          flex: 3,
          child: _ControlledTextField(
            key: ValueKey('$keyPrefix-${label.toLowerCase()}-$value'),
            initialValue: value,
            semanticLabel: label,
            hint: hint ?? label,
            obscureText: obscureText,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}
