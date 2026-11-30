import 'package:flutter/material.dart';

import 'package:apidash/core/carbon.dart' hide Theme;

class CMdWriterToolbar extends StatelessWidget {
  const CMdWriterToolbar({
    super.key,
    required this.onHeading,
    required this.onBold,
    required this.onItalic,
    required this.onLink,
    required this.onBulletedList,
    required this.onNumberedList,
    required this.onQuote,
    required this.onCode,
    this.compact = false,
  });

  final VoidCallback onHeading;
  final VoidCallback onBold;
  final VoidCallback onItalic;
  final VoidCallback onLink;
  final VoidCallback onBulletedList;
  final VoidCallback onNumberedList;
  final VoidCallback onQuote;
  final VoidCallback onCode;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Container(
      decoration: BoxDecoration(
        color: tokens.layer01,
        border: Border(bottom: BorderSide(color: tokens.borderSubtle01)),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: Spacing.v8px05remSpacing03,
        vertical: Spacing.v4px025remSpacing02,
      ),
      child: compact
          ? SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: _buttons(context),
              ),
            )
          : Wrap(
              spacing: Spacing.v4px025remSpacing02,
              runSpacing: Spacing.v4px025remSpacing02,
              children: _buttons(context),
            ),
    );
  }

  List<Widget> _buttons(BuildContext context) {
    return [
      _button(context, 'Heading', CIcons.textCreation, onHeading),
      _button(context, 'Bold', CIcons.textBold, onBold),
      _button(context, 'Italic', CIcons.textItalic, onItalic),
      _button(context, 'Link', CIcons.link, onLink),
      _button(context, 'Bulleted list', CIcons.listBulleted, onBulletedList),
      _button(context, 'Numbered list', CIcons.listNumbered, onNumberedList),
      _button(context, 'Quote', CIcons.quotes, onQuote),
      _button(context, 'Code block', CIcons.code, onCode),
    ];
  }

  Widget _button(
    BuildContext context,
    String tooltip,
    IconData icon,
    VoidCallback onTap,
  ) {
    final tokens = context.tokens;

    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        label: tooltip,
        child: CButton.icon(
          kind: CButtonKind.ghost,
          size: CButtonSize.sm,
          onTap: onTap,
          icon: Icon(icon, size: 16, color: tokens.iconPrimary),
        ),
      ),
    );
  }
}
