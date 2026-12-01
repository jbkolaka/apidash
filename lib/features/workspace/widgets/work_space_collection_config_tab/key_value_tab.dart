part of 'work_space_config_tabs.dart';

class _KeyValueTab extends StatelessWidget {
  const _KeyValueTab({
    required this.title,
    required this.items,
    required this.onAdd,
    required this.onChanged,
    required this.onRemove,
  });

  final String title;
  final List<WorkspaceKeyValue> items;
  final VoidCallback onAdd;
  final void Function(int index, WorkspaceKeyValue item) onChanged;
  final void Function(int index) onRemove;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Padding(
      padding: const EdgeInsets.all(Spacing.v12px075remSpacing04),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TypeScale.label01.copyWith(
                    color: tokens.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              CButton(
                label: 'Add row',
                size: CButtonSize.sm,
                kind: CButtonKind.ghost,
                icon: Icon(CIcons.add, size: 14, color: tokens.iconInteractive),
                onTap: onAdd,
              ),
            ],
          ),
          const SizedBox(height: Spacing.v8px05remSpacing03),
          Expanded(
            child: ListView.separated(
              itemCount: items.length,
              separatorBuilder: (context, index) =>
                  Divider(height: 1, color: tokens.borderSubtle00),
              itemBuilder: (context, index) => _KeyValueRow(
                key: ValueKey('$index-${items[index].key}'),
                item: items[index],
                onChanged: (item) => onChanged(index, item),
                onRemove: () => onRemove(index),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

