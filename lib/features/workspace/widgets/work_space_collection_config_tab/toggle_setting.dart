part of 'work_space_config_tabs.dart';

class _ToggleSetting extends StatelessWidget {
  const _ToggleSetting({
    required this.label,
    required this.value,
    required this.onToggle,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Padding(
      padding: const EdgeInsets.only(bottom: Spacing.v12px075remSpacing04),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TypeScale.bodyCompact01.copyWith(
                color: tokens.textPrimary,
              ),
            ),
          ),
          CToggle(
            size: CToggleSize.sm,
            showStatusLabel: false,
            value: value,
            onToggle: onToggle,
          ),
        ],
      ),
    );
  }
}
