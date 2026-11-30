import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:markdown/markdown.dart' as md;

import 'package:apidash/core/carbon.dart' hide Theme;

class CMdWriterPreview extends StatelessWidget {
  const CMdWriterPreview({super.key, required this.data, this.compact = false});

  final String data;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final styleSheet = MarkdownStyleSheet.fromTheme(Theme.of(context)).copyWith(
      p: TypeScale.body01.copyWith(color: tokens.textPrimary),
      a: TypeScale.body01.copyWith(color: tokens.linkPrimary),
      code: TypeScale.bodyCompact01.copyWith(color: tokens.textPrimary),
      em: TypeScale.body01.copyWith(color: tokens.textPrimary),
      strong: TypeScale.body01.copyWith(
        color: tokens.textPrimary,
        fontWeight: FontWeight.w600,
      ),
      del: TypeScale.body01.copyWith(color: tokens.textSecondary),
      blockquote: TypeScale.body01.copyWith(color: tokens.textSecondary),
      h1: TypeScale.heading04.copyWith(color: tokens.textPrimary),
      h2: TypeScale.heading03.copyWith(color: tokens.textPrimary),
      h3: TypeScale.heading02.copyWith(color: tokens.textPrimary),
      h4: TypeScale.heading01.copyWith(color: tokens.textPrimary),
      h5: TypeScale.heading01.copyWith(color: tokens.textSecondary),
      h6: TypeScale.heading01.copyWith(color: tokens.textHelper),
    );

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
              data: 'Preview',
              style: TypeScale.label01.copyWith(color: tokens.textSecondary),
            ),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(
              compact
                  ? Spacing.v12px075remSpacing04
                  : Spacing.v24px15remSpacing06,
            ),
            child: MarkdownBody(
              data: data.trim().isEmpty ? '_Nothing to preview yet._' : data,
              selectable: true,
              styleSheet: styleSheet,
              extensionSet: md.ExtensionSet.gitHubFlavored,
            ),
          ),
        ),
      ],
    );
  }
}
