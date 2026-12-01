part of '../work_space_config_tabs.dart';

extension AuthAsap on _AuthTabState {
  Widget _asapOptionalContent(AppThemeTokens tokens) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'asap-subject',
          label: 'Subject',
          value: widget.asapSubject,
          onChanged: widget.onAsapSubjectChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        Text(
          'Additional claims',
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
                  controller: TextEditingController(
                    text: widget.asapAdditionalClaims,
                  ),
                  maxLines: 4,
                  onChanged: widget.onAsapAdditionalClaimsChanged,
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
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'asap-expiry',
          label: 'Expiry',
          value: widget.asapExpiry,
          hint: 'e.g. 3600, default: 1h',
          onChanged: widget.onAsapExpiryChanged,
        ),
      ],
    );
  }

  Future<void> _openAsapAlgorithmMenu(BuildContext context) async {
    if (_isAsapAlgorithmMenuOpen) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset(0, renderBox.size.height));
    setState(() => _isAsapAlgorithmMenuOpen = true);
    try {
      await CMenu.showAtPosition<WorkspaceAsapAlgorithm>(
        context: context,
        position: position,
        props: CMenuProps(
          items: [
            for (final algorithm in WorkspaceAsapAlgorithm.values)
              CMenuItem(label: algorithm.label, value: algorithm),
          ],
          size: CMenuSize.sm,
          minWidth: Breakpoint.asideLeftMinWidth,
          maxWidth: Breakpoint.asideLeftMinWidth,
          onSelect: (value) {
            if (value is WorkspaceAsapAlgorithm) {
              widget.onAsapAlgorithmChanged(value);
            }
          },
        ),
      );
    } finally {
      if (mounted) setState(() => _isAsapAlgorithmMenuOpen = false);
    }
  }

  Widget _buildAsapForm(AppThemeTokens tokens) {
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
                  value: widget.asapAlgorithm.label,
                  isOpen: _isAsapAlgorithmMenuOpen,
                  onTap: () => _openAsapAlgorithmMenu(context),
                ),
              ),
              const SizedBox(height: Spacing.v16px1remSpacing05),
              _credentialFieldRow(
                tokens: tokens,
                keyPrefix: 'asap-issuer',
                label: 'Issuer',
                value: widget.asapIssuer,
                onChanged: widget.onAsapIssuerChanged,
              ),
              const SizedBox(height: Spacing.v16px1remSpacing05),
              _credentialFieldRow(
                tokens: tokens,
                keyPrefix: 'asap-audience',
                label: 'Audience',
                value: widget.asapAudience,
                onChanged: widget.onAsapAudienceChanged,
              ),
              const SizedBox(height: Spacing.v16px1remSpacing05),
              _credentialFieldRow(
                tokens: tokens,
                keyPrefix: 'asap-key-id',
                label: 'Key ID',
                value: widget.asapKeyId,
                onChanged: widget.onAsapKeyIdChanged,
              ),
              const SizedBox(height: Spacing.v16px1remSpacing05),
              Text(
                'Private key',
                style: TypeScale.label01.copyWith(color: tokens.textSecondary),
              ),
              const SizedBox(height: Spacing.v8px05remSpacing03),
              CButton(
                label: 'Select File',
                size: CButtonSize.sm,
                kind: CButtonKind.secondary,
                onTap: () {},
              ),
              const SizedBox(height: Spacing.v8px05remSpacing03),
              Container(
                height: 120,
                decoration: BoxDecoration(
                  color: tokens.field01,
                  border: Border.all(color: tokens.borderSubtle01),
                ),
                child: TextField(
                  controller: TextEditingController(
                    text: widget.asapPrivateKey,
                  ),
                  maxLines: 5,
                  onChanged: widget.onAsapPrivateKeyChanged,
                  style: TypeScale.bodyCompact01.copyWith(
                    color: tokens.textPrimary,
                  ),
                  decoration: InputDecoration(
                    hintText: '-----BEGIN PRIVATE KEY-----',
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
              const SizedBox(height: Spacing.v24px15remSpacing06),
              CAccordion(
                props: CAccordionProps(
                  size: CAccordionSize.sm,
                  items: [
                    CAccordionItem(
                      title: 'Optional',
                      content: _asapOptionalContent(tokens),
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
