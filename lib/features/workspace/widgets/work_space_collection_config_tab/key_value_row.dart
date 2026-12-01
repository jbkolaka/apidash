part of 'work_space_config_tabs.dart';

class _KeyValueRow extends StatelessWidget {
  const _KeyValueRow({
    super.key,
    required this.item,
    required this.onChanged,
    required this.onRemove,
  });

  final WorkspaceKeyValue item;
  final ValueChanged<WorkspaceKeyValue> onChanged;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Row(
      children: [
        CCheckbox(
          value: item.enabled,
          onChange: (value) => onChanged(item.copyWith(enabled: value)),
        ),
        const SizedBox(width: Spacing.v8px05remSpacing03),
        Expanded(
          flex: 2,
          child: _ControlledTextField(
            initialValue: item.key,
            semanticLabel: 'Key',
            hint: 'Key',
            onChanged: (value) => onChanged(item.copyWith(key: value)),
          ),
        ),
        const SizedBox(width: Spacing.v8px05remSpacing03),
        Expanded(
          flex: 3,
          child: _ControlledTextField(
            initialValue: item.value,
            semanticLabel: 'Value',
            hint: 'Value',
            onChanged: (value) => onChanged(item.copyWith(value: value)),
          ),
        ),
        WorkSpaceTooltipLabel(
          label: 'Remove row',
          child: SizedBox(
            width: 14,
            height: 14,
            child: InkWell(
              onTap: onRemove,
              child: Icon(CIcons.close, size: 14, color: tokens.iconSecondary),
            ),
          ),
        ),
      ],
    );
  }
}

