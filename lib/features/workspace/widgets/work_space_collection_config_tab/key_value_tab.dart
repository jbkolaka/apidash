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
          CDataTable(
            props: CDataTableProps(
              columns: [
                CDataTableColumn(
                  key: 'enabled',
                  label: '',
                  sortable: false,
                  width: 44,
                  cellBuilder: (context, value, rowIndex) => CCheckbox(
                    value: items[rowIndex].enabled,
                    onChange: (checked) => onChanged(
                      rowIndex,
                      items[rowIndex].copyWith(enabled: checked),
                    ),
                  ),
                ),
                CDataTableColumn(
                  key: 'key',
                  label: 'Key',
                  sortable: false,
                  width: 180,
                  cellBuilder: (context, value, rowIndex) =>
                      _ControlledTextField(
                    key: ValueKey(
                      'kv-key-$rowIndex-${items[rowIndex].key}',
                    ),
                    initialValue: items[rowIndex].key,
                    semanticLabel: 'Key',
                    hint: 'Key',
                    onChanged: (updated) => onChanged(
                      rowIndex,
                      items[rowIndex].copyWith(key: updated),
                    ),
                  ),
                ),
                CDataTableColumn(
                  key: 'value',
                  label: 'Value',
                  sortable: false,
                  width: 180,
                  cellBuilder: (context, value, rowIndex) =>
                      _ControlledTextField(
                    key: ValueKey(
                      'kv-value-$rowIndex-${items[rowIndex].value}',
                    ),
                    initialValue: items[rowIndex].value,
                    semanticLabel: 'Value',
                    hint: 'Value',
                    onChanged: (updated) => onChanged(
                      rowIndex,
                      items[rowIndex].copyWith(value: updated),
                    ),
                  ),
                ),
                CDataTableColumn(
                  key: 'remove',
                  label: '',
                  sortable: false,
                  width: 44,
                  cellBuilder: (context, value, rowIndex) => InkWell(
                    onTap: () => onRemove(rowIndex),
                    child: Icon(
                      CIcons.close,
                      size: 14,
                      color: tokens.iconSecondary,
                    ),
                  ),
                ),
              ],
              rows: [
                for (var index = 0; index < items.length; index++)
                  <String, Object?>{
                    'enabled': items[index].enabled,
                    'key': items[index].key,
                    'value': items[index].value,
                    'index': index,
                  },
              ],
              emptyMessage: 'No data available',
              rowHeight: 44,
            ),
          ),
        ],
      ),
    );
  }
}
