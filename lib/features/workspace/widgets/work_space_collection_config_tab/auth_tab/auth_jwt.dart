part of '../work_space_config_tabs.dart';

extension AuthJwt on _AuthTabState {
  Widget _jwtAdvancedContent(AppThemeTokens tokens) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Postman auto-generates default values for some of these fields '
          'unless a value is specified.',
          style: TypeScale.caption01.copyWith(color: tokens.textSecondary),
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'jwt-request-header-prefix',
          label: 'Request header prefix',
          value: widget.jwtRequestHeaderPrefix,
          onChanged: widget.onJwtRequestHeaderPrefixChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        Text(
          'JWT headers',
          style: TypeScale.label01.copyWith(color: tokens.textSecondary),
        ),
        const SizedBox(height: Spacing.v8px05remSpacing03),
        Container(
          height: 96,
          decoration: BoxDecoration(
            color: tokens.field01,
            border: Border.all(color: tokens.borderSubtle01),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextField(
                  controller: TextEditingController(text: widget.jwtHeaders),
                  maxLines: 4,
                  onChanged: widget.onJwtHeadersChanged,
                  style: TypeScale.bodyCompact01.copyWith(
                    color: tokens.textPrimary,
                  ),
                  decoration: InputDecoration(
                    hintText: '{}',
                    hintStyle: TypeScale.bodyCompact01.copyWith(
                      color: tokens.textPlaceholder,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.all(
                      Spacing.v8px05remSpacing03,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(Spacing.v8px05remSpacing03),
                child: Text(
                  '{}',
                  style: TypeScale.bodyCompact01.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: Spacing.v8px05remSpacing03),
        Text(
          'Headers specific to the algorithm are added automatically.',
          style: TypeScale.caption01.copyWith(color: tokens.textSecondary),
        ),
      ],
    );
  }

  Future<void> _openJwtAlgorithmMenu(BuildContext context) async {
    if (_isJwtAlgorithmMenuOpen) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset(0, renderBox.size.height));
    setState(() => _isJwtAlgorithmMenuOpen = true);
    try {
      await CMenu.showAtPosition<WorkspaceJwtAlgorithm>(
        context: context,
        position: position,
        props: CMenuProps(
          items: [
            for (final algorithm in WorkspaceJwtAlgorithm.values)
              CMenuItem(label: algorithm.label, value: algorithm),
          ],
          size: CMenuSize.sm,
          minWidth: Breakpoint.asideLeftMinWidth,
          maxWidth: Breakpoint.asideLeftMinWidth,
          onSelect: (value) {
            if (value is WorkspaceJwtAlgorithm) {
              widget.onJwtAlgorithmChanged(value);
            }
          },
        ),
      );
    } finally {
      if (mounted) setState(() => _isJwtAlgorithmMenuOpen = false);
    }
  }

  Widget _buildJwtBearerForm(AppThemeTokens tokens) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(left: Spacing.v16px1remSpacing05),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Builder(
                builder: (context) => _oauth2DropdownRow(
                  tokens: tokens,
                  label: 'Algorithm',
                  value: widget.jwtAlgorithm.label,
                  isOpen: _isJwtAlgorithmMenuOpen,
                  onTap: () => _openJwtAlgorithmMenu(context),
                ),
              ),
              const SizedBox(height: Spacing.v16px1remSpacing05),
              _credentialFieldRow(
                tokens: tokens,
                keyPrefix: 'jwt-secret',
                label: 'Secret',
                value: widget.jwtSecret,
                onChanged: widget.onJwtSecretChanged,
              ),
              const SizedBox(height: Spacing.v8px05remSpacing03),
              Align(
                alignment: Alignment.centerLeft,
                child: CCheckbox(
                  value: widget.jwtSecretBase64Encoded,
                  label: 'Secret Base64 encoded',
                  onChange: widget.onJwtSecretBase64EncodedChanged,
                ),
              ),
              const SizedBox(height: Spacing.v16px1remSpacing05),
              Text(
                'Payload',
                style: TypeScale.label01.copyWith(color: tokens.textSecondary),
              ),
              const SizedBox(height: Spacing.v8px05remSpacing03),
              Container(
                height: 120,
                decoration: BoxDecoration(
                  color: tokens.field01,
                  border: Border.all(color: tokens.borderSubtle01),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: TextField(
                        controller: TextEditingController(
                          text: widget.jwtPayload,
                        ),
                        maxLines: 5,
                        onChanged: widget.onJwtPayloadChanged,
                        style: TypeScale.bodyCompact01.copyWith(
                          color: tokens.textPrimary,
                        ),
                        decoration: InputDecoration(
                          hintText: '{}',
                          hintStyle: TypeScale.bodyCompact01.copyWith(
                            color: tokens.textPlaceholder,
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.all(
                            Spacing.v8px05remSpacing03,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(Spacing.v8px05remSpacing03),
                      child: Text(
                        '{}',
                        style: TypeScale.bodyCompact01.copyWith(
                          color: tokens.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: Spacing.v24px15remSpacing06),
              CAccordion(
                props: CAccordionProps(
                  size: CAccordionSize.sm,
                  items: [
                    CAccordionItem(
                      title: 'Advanced configuration',
                      content: _jwtAdvancedContent(tokens),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
