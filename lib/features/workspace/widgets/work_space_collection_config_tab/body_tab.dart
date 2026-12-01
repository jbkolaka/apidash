part of 'work_space_config_tabs.dart';

class _BodyTab extends StatefulWidget {
  const _BodyTab({
    required this.bodyType,
    required this.body,
    required this.onBodyTypeChanged,
    required this.onBodyChanged,
  });

  final WorkspaceBodyType bodyType;
  final String body;
  final ValueChanged<WorkspaceBodyType> onBodyTypeChanged;
  final ValueChanged<String> onBodyChanged;

  @override
  State<_BodyTab> createState() => _BodyTabState();
}

class _BodyTabState extends State<_BodyTab> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.body);
  }

  @override
  void didUpdateWidget(covariant _BodyTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.body != _controller.text && widget.body != oldWidget.body) {
      _controller.text = widget.body;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final isJson = widget.bodyType == WorkspaceBodyType.json;

    return Padding(
      padding: const EdgeInsets.all(Spacing.v12px075remSpacing04),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CContentSwitcher(
            props: CContentSwitcherProps(
              size: CContentSwitcherSize.sm,
              expand: false,
              initialIndex: isJson ? 1 : 0,
              options: const [
                CContentSwitcherOption(label: 'none'),
                CContentSwitcherOption(label: 'raw (JSON)'),
              ],
              onSelectionChanged: (index) => widget.onBodyTypeChanged(
                index == 1 ? WorkspaceBodyType.json : WorkspaceBodyType.none,
              ),
            ),
          ),
          const SizedBox(height: Spacing.v8px05remSpacing03),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(Spacing.v8px05remSpacing03),
              decoration: BoxDecoration(
                color: tokens.field01,
                border: Border.all(color: tokens.borderSubtle01),
              ),
              child: TextField(
                controller: _controller,
                maxLines: null,
                expands: true,
                enabled: isJson,
                style: TypeScale.bodyCompact01.copyWith(
                  color: tokens.textPrimary,
                ),
                decoration: InputDecoration(
                  hintText: 'Request body (JSON)',
                  hintStyle: TypeScale.bodyCompact01.copyWith(
                    color: tokens.textPlaceholder,
                  ),
                  border: InputBorder.none,
                ),
                onChanged: widget.onBodyChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

