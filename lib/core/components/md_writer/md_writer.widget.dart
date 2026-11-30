import 'package:flutter/material.dart';

import 'package:apidash/core/carbon.dart' hide Theme;

const String _sampleMarkdown = '''# Carbon MD writer

Write **Markdown** on the left and see the rendered result on the right.

- Use the toolbar to format text
- Links work with [flutter_markdown_plus](https://pub.dev/packages/flutter_markdown_plus)

```dart
final writer = CMdWriter();
```
''';

enum CMdWriterViewMode { split, editor, preview }

class CMdWriter extends StatefulWidget {
  const CMdWriter({
    super.key,
    this.initialMarkdown = _sampleMarkdown,
    this.onChanged,
    this.compact = false,
  });

  final String initialMarkdown;
  final ValueChanged<String>? onChanged;
  final bool compact;

  @override
  State<CMdWriter> createState() => _CMdWriterState();
}

class _CMdWriterState extends State<CMdWriter> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;
  CMdWriterViewMode _viewMode = CMdWriterViewMode.split;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialMarkdown);
    _focusNode = FocusNode();
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _emit() {
    widget.onChanged?.call(_controller.text);
    setState(() {});
  }

  void _toggleViewMode(CMdWriterViewMode mode) {
    setState(() {
      _viewMode = _viewMode == mode ? CMdWriterViewMode.split : mode;
    });
  }

  void _replace(String text, TextSelection selection) {
    _controller.value = TextEditingValue(text: text, selection: selection);
    _focusNode.requestFocus();
    _emit();
  }

  (int start, int end) _selectionRange() {
    final selection = _controller.selection;
    final length = _controller.text.length;
    final start = selection.start < 0 ? length : selection.start;
    final end = selection.end < 0 ? start : selection.end;
    return (start, end);
  }

  void _wrap(String before, String after, String placeholder) {
    final (start, end) = _selectionRange();
    final selected = start == end
        ? placeholder
        : _controller.text.substring(start, end);
    final replacement = '$before$selected$after';
    final newText = _controller.text.replaceRange(start, end, replacement);
    final cursor = start + before.length + selected.length + after.length;
    _replace(newText, TextSelection.collapsed(offset: cursor));
  }

  void _prefixLines(String prefix) {
    final (start, end) = _selectionRange();
    final text = _controller.text;
    final lines = text.split('\n');
    final firstLine = text.substring(0, start).split('\n').length - 1;
    final lastLine = text.substring(0, end).split('\n').length - 1;

    for (
      var index = firstLine;
      index <= lastLine && index < lines.length;
      index++
    ) {
      if (!lines[index].startsWith(prefix)) {
        lines[index] = '$prefix${lines[index]}';
      }
    }

    final newText = lines.join('\n');
    final cursor = _lineStart(newText, firstLine) + prefix.length;
    _replace(newText, TextSelection.collapsed(offset: cursor));
  }

  int _lineStart(String text, int lineIndex) {
    var offset = 0;
    final lines = text.split('\n');
    for (var index = 0; index < lineIndex && index < lines.length; index++) {
      offset += lines[index].length + 1;
    }
    return offset;
  }

  void _link() {
    final (start, end) = _selectionRange();
    final label = start == end
        ? 'link text'
        : _controller.text.substring(start, end);
    final url = 'https://example.com';
    final replacement = '[$label]($url)';
    final newText = _controller.text.replaceRange(start, end, replacement);
    final urlStart = start + label.length + 3;
    final urlEnd = urlStart + url.length;
    _replace(
      newText,
      TextSelection(baseOffset: urlStart, extentOffset: urlEnd),
    );
  }

  void _codeBlock() {
    final (start, end) = _selectionRange();
    final selected = start == end
        ? '// Write code here'
        : _controller.text.substring(start, end);
    final replacement = '\n```dart\n$selected\n```\n';
    final newText = _controller.text.replaceRange(start, end, replacement);
    final cursor = start + replacement.length;
    _replace(newText, TextSelection.collapsed(offset: cursor));
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final compact = widget.compact;

    return Container(
      decoration: BoxDecoration(
        color: tokens.layer01,
        border: Border.all(color: tokens.borderSubtle01),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildHeader(tokens, compact),
          CMdWriterToolbar(
            compact: compact,
            onHeading: () => _prefixLines('# '),
            onBold: () => _wrap('**', '**', 'bold text'),
            onItalic: () => _wrap('*', '*', 'italic text'),
            onLink: _link,
            onBulletedList: () => _prefixLines('- '),
            onNumberedList: () => _prefixLines('1. '),
            onQuote: () => _prefixLines('> '),
            onCode: _codeBlock,
          ),
          Expanded(child: _buildContent(tokens, compact)),
        ],
      ),
    );
  }

  Widget _buildContent(AppThemeTokens tokens, bool compact) {
    if (_viewMode == CMdWriterViewMode.editor) {
      return _buildEditor(tokens, compact);
    }
    if (_viewMode == CMdWriterViewMode.preview) {
      return CMdWriterPreview(data: _controller.text, compact: compact);
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final stacked = constraints.maxWidth < 900;
        final divider = Container(
          width: stacked ? null : 1,
          height: stacked ? 1 : null,
          color: tokens.borderSubtle01,
        );

        return stacked
            ? Column(
                children: [
                  Expanded(child: _buildEditor(tokens, compact)),
                  divider,
                  Expanded(
                    child: CMdWriterPreview(
                      data: _controller.text,
                      compact: compact,
                    ),
                  ),
                ],
              )
            : Row(
                children: [
                  Expanded(child: _buildEditor(tokens, compact)),
                  divider,
                  Expanded(
                    child: CMdWriterPreview(
                      data: _controller.text,
                      compact: compact,
                    ),
                  ),
                ],
              );
      },
    );
  }

  Widget _buildHeader(AppThemeTokens tokens, bool compact) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final showCount = !compact && constraints.maxWidth >= 420;

        return Container(
          height: compact ? 32 : 48,
          padding: const EdgeInsets.symmetric(
            horizontal: Spacing.v16px1remSpacing05,
          ),
          decoration: BoxDecoration(
            color: tokens.layer01,
            border: Border(bottom: BorderSide(color: tokens.borderSubtle01)),
          ),
          child: Row(
            children: [
              Icon(CIcons.document, size: 16, color: tokens.iconPrimary),
              if (!compact) ...[
                const SizedBox(width: Spacing.v8px05remSpacing03),
                Flexible(
                  child: CText(
                    data: 'Markdown writer',
                    overflow: TextOverflow.ellipsis,
                    style: TypeScale.heading02.copyWith(
                      color: tokens.textPrimary,
                    ),
                  ),
                ),
              ],
              const Spacer(),
              if (showCount) ...[
                CText(
                  data: '${_controller.text.length} characters',
                  style: TypeScale.caption01.copyWith(color: tokens.textHelper),
                ),
                const SizedBox(width: Spacing.v8px05remSpacing03),
              ],
              _buildViewToggle(tokens),
            ],
          ),
        );
      },
    );
  }

  Widget _buildViewToggle(AppThemeTokens tokens) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _modeButton(tokens, 'Editor', CIcons.edit, CMdWriterViewMode.editor),
        const SizedBox(width: Spacing.v4px025remSpacing02),
        _modeButton(tokens, 'Preview', CIcons.view, CMdWriterViewMode.preview),
      ],
    );
  }

  Widget _modeButton(
    AppThemeTokens tokens,
    String tooltip,
    IconData icon,
    CMdWriterViewMode mode,
  ) {
    final active = _viewMode == mode;

    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        selected: active,
        label: tooltip,
        child: CButton.icon(
          kind: active ? CButtonKind.tertiary : CButtonKind.ghost,
          size: CButtonSize.sm,
          onTap: () => _toggleViewMode(mode),
          icon: Icon(
            icon,
            size: 16,
            color: active ? tokens.iconPrimary : tokens.iconSecondary,
          ),
        ),
      ),
    );
  }

  Widget _buildEditor(AppThemeTokens tokens, bool compact) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          height: compact ? 32 : 40,
          padding: const EdgeInsets.symmetric(
            horizontal: Spacing.v16px1remSpacing05,
          ),
          decoration: BoxDecoration(
            color: tokens.layer02,
            border: Border(bottom: BorderSide(color: tokens.borderSubtle01)),
          ),
          child: Align(
            alignment: Alignment.centerLeft,
            child: CText(
              data: 'Source',
              style: TypeScale.label01.copyWith(color: tokens.textSecondary),
            ),
          ),
        ),
        Expanded(
          child: TextField(
            controller: _controller,
            focusNode: _focusNode,
            expands: true,
            maxLines: null,
            minLines: null,
            keyboardType: TextInputType.multiline,
            textCapitalization: TextCapitalization.sentences,
            textAlignVertical: TextAlignVertical.top,
            cursorColor: tokens.focus,
            style: TypeScale.bodyCompact01.copyWith(color: tokens.textPrimary),
            decoration: InputDecoration(
              filled: true,
              fillColor: tokens.field01,
              hintText: 'Write Markdown…',
              hintStyle: TypeScale.bodyCompact01.copyWith(
                color: tokens.textPlaceholder,
              ),
              contentPadding: const EdgeInsets.all(Spacing.v16px1remSpacing05),
              border: OutlineInputBorder(
                borderSide: BorderSide(color: tokens.borderSubtle01),
                borderRadius: BorderRadius.zero,
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: tokens.borderSubtle01),
                borderRadius: BorderRadius.zero,
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: tokens.focus),
                borderRadius: BorderRadius.zero,
              ),
            ),
            onChanged: (_) => _emit(),
          ),
        ),
      ],
    );
  }
}

class CMdWriterPage extends StatelessWidget {
  const CMdWriterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Scaffold(
      backgroundColor: tokens.background,
      appBar: AppBar(title: const Text('Carbon MD writer'), centerTitle: false),
      body: Padding(
        padding: const EdgeInsets.all(Spacing.v24px15remSpacing06),
        child: const CMdWriter(),
      ),
    );
  }
}
