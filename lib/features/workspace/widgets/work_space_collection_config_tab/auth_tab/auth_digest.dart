part of '../work_space_config_tabs.dart';

extension AuthDigest on _AuthTabState {
  Widget _digestAdvancedContent(AppThemeTokens tokens) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Api-dash auto-generates default values for some of these fields '
          'unless a value is specified.',
          style: TypeScale.caption01.copyWith(color: tokens.textSecondary),
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'digest-realm',
          label: 'Realm',
          value: widget.digestRealm,
          onChanged: widget.onDigestRealmChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'digest-nonce',
          label: 'Nonce',
          value: widget.digestNonce,
          onChanged: widget.onDigestNonceChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _digestAlgorithmRow(tokens),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'digest-qop',
          label: 'Qop',
          value: widget.digestQop,
          onChanged: widget.onDigestQopChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'digest-nonce-count',
          label: 'Nonce count',
          value: widget.digestNonceCount,
          onChanged: widget.onDigestNonceCountChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'digest-client-nonce',
          label: 'Client nonce',
          value: widget.digestClientNonce,
          onChanged: widget.onDigestClientNonceChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'digest-opaque',
          label: 'Opaque',
          value: widget.digestOpaque,
          onChanged: widget.onDigestOpaqueChanged,
        ),
      ],
    );
  }

  Widget _digestAlgorithmRow(AppThemeTokens tokens) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 1,
          child: Text(
            'Algorithm',
            style: TypeScale.label01.copyWith(color: tokens.textSecondary),
          ),
        ),
        const SizedBox(width: Spacing.v8px05remSpacing03),
        Expanded(
          flex: 3,
          child: Builder(
            builder: (context) => _buildDigestAlgorithmTrigger(context, tokens),
          ),
        ),
      ],
    );
  }

  Widget _buildDigestAlgorithmTrigger(
    BuildContext context,
    AppThemeTokens tokens,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _openDigestAlgorithmMenu(context),
        hoverColor: tokens.layerHover01,
        child: Container(
          width: double.infinity,
          height: Spacing.v40px25remSpacing08,
          padding: const EdgeInsets.symmetric(
            horizontal: Spacing.v16px1remSpacing05,
          ),
          decoration: BoxDecoration(
            color: tokens.field01,
            border: Border.all(
              color: _isDigestAlgorithmMenuOpen
                  ? tokens.borderInteractive
                  : tokens.borderSubtle01,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  widget.digestAlgorithm.label,
                  overflow: TextOverflow.ellipsis,
                  style: TypeScale.bodyCompact01.copyWith(
                    color: tokens.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: Spacing.v8px05remSpacing03),
              Icon(CIcons.chevronDown, size: 16, color: tokens.iconSecondary),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openDigestAlgorithmMenu(BuildContext context) async {
    if (_isDigestAlgorithmMenuOpen) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset(0, renderBox.size.height));
    setState(() => _isDigestAlgorithmMenuOpen = true);
    try {
      await CMenu.showAtPosition<WorkspaceDigestAlgorithm>(
        context: context,
        position: position,
        props: CMenuProps(
          items: [
            for (final algorithm in WorkspaceDigestAlgorithm.values)
              CMenuItem(label: algorithm.label, value: algorithm),
          ],
          size: CMenuSize.sm,
          minWidth: Breakpoint.asideLeftMinWidth,
          maxWidth: Breakpoint.asideLeftMinWidth,
          onSelect: (value) {
            if (value is WorkspaceDigestAlgorithm) {
              widget.onDigestAlgorithmChanged(value);
            }
          },
        ),
      );
    } finally {
      if (mounted) setState(() => _isDigestAlgorithmMenuOpen = false);
    }
  }

  Widget _buildDigestAuthForm(AppThemeTokens tokens) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(left: Spacing.v16px1remSpacing05),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _credentialFieldRow(
                tokens: tokens,
                keyPrefix: 'digest',
                label: 'Username',
                value: widget.digestUsername,
                onChanged: widget.onDigestUsernameChanged,
              ),
              const SizedBox(height: Spacing.v16px1remSpacing05),
              _credentialFieldRow(
                tokens: tokens,
                keyPrefix: 'digest',
                label: 'Password',
                value: widget.digestPassword,
                obscureText: true,
                onChanged: widget.onDigestPasswordChanged,
              ),
              const SizedBox(height: Spacing.v16px1remSpacing05),
              CAccordion(
                props: CAccordionProps(
                  size: CAccordionSize.sm,
                  items: [
                    CAccordionItem(
                      title: 'Advanced configuration',
                      content: _digestAdvancedContent(tokens),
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
