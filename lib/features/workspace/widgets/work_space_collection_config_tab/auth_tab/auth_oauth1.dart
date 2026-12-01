part of '../work_space_config_tabs.dart';

extension AuthOauth1 on _AuthTabState {
  Widget _oauth1AdvancedContent(AppThemeTokens tokens) {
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
          keyPrefix: 'oauth1-callback-url',
          label: 'Callback URL',
          value: widget.oauth1CallbackUrl,
          onChanged: widget.onOauth1CallbackUrlChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'oauth1-verifier',
          label: 'Verifier',
          value: widget.oauth1Verifier,
          onChanged: widget.onOauth1VerifierChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'oauth1-timestamp',
          label: 'Timestamp',
          value: widget.oauth1Timestamp,
          onChanged: widget.onOauth1TimestampChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'oauth1-nonce',
          label: 'Nonce',
          value: widget.oauth1Nonce,
          onChanged: widget.onOauth1NonceChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'oauth1-version',
          label: 'Version',
          value: widget.oauth1Version,
          onChanged: widget.onOauth1VersionChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'oauth1-realm',
          label: 'Realm',
          value: widget.oauth1Realm,
          hint: 'testrealm@example.com',
          onChanged: widget.onOauth1RealmChanged,
        ),
      ],
    );
  }

  Future<void> _openOauth1SignatureMethodMenu(BuildContext context) async {
    if (_isOauth1SignatureMethodMenuOpen) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset(0, renderBox.size.height));
    setState(() => _isOauth1SignatureMethodMenuOpen = true);
    try {
      await CMenu.showAtPosition<WorkspaceOAuth1SignatureMethod>(
        context: context,
        position: position,
        props: CMenuProps(
          items: [
            for (final method in WorkspaceOAuth1SignatureMethod.values)
              CMenuItem(label: method.label, value: method),
          ],
          size: CMenuSize.sm,
          minWidth: Breakpoint.asideLeftMinWidth,
          maxWidth: Breakpoint.asideLeftMinWidth,
          onSelect: (value) {
            if (value is WorkspaceOAuth1SignatureMethod) {
              widget.onOauth1SignatureMethodChanged(value);
            }
          },
        ),
      );
    } finally {
      if (mounted) setState(() => _isOauth1SignatureMethodMenuOpen = false);
    }
  }

  Widget _buildOauth1Form(AppThemeTokens tokens) {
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
                  label: 'Signature Method',
                  value: widget.oauth1SignatureMethod.label,
                  isOpen: _isOauth1SignatureMethodMenuOpen,
                  onTap: () => _openOauth1SignatureMethodMenu(context),
                ),
              ),
              const SizedBox(height: Spacing.v16px1remSpacing05),
              _credentialFieldRow(
                tokens: tokens,
                keyPrefix: 'oauth1-consumer-key',
                label: 'Consumer Key',
                value: widget.oauth1ConsumerKey,
                onChanged: widget.onOauth1ConsumerKeyChanged,
              ),
              const SizedBox(height: Spacing.v16px1remSpacing05),
              _credentialFieldRow(
                tokens: tokens,
                keyPrefix: 'oauth1-consumer-secret',
                label: 'Consumer Secret',
                value: widget.oauth1ConsumerSecret,
                onChanged: widget.onOauth1ConsumerSecretChanged,
              ),
              const SizedBox(height: Spacing.v16px1remSpacing05),
              _credentialFieldRow(
                tokens: tokens,
                keyPrefix: 'oauth1-access-token',
                label: 'Access Token',
                value: widget.oauth1AccessToken,
                onChanged: widget.onOauth1AccessTokenChanged,
              ),
              const SizedBox(height: Spacing.v16px1remSpacing05),
              _credentialFieldRow(
                tokens: tokens,
                keyPrefix: 'oauth1-token-secret',
                label: 'Token Secret',
                value: widget.oauth1TokenSecret,
                onChanged: widget.onOauth1TokenSecretChanged,
              ),
              const SizedBox(height: Spacing.v24px15remSpacing06),
              CAccordion(
                props: CAccordionProps(
                  size: CAccordionSize.sm,
                  items: [
                    CAccordionItem(
                      title: 'Advanced configuration',
                      content: _oauth1AdvancedContent(tokens),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: Spacing.v16px1remSpacing05),
              Align(
                alignment: Alignment.centerLeft,
                child: CCheckbox(
                  value: widget.oauth1IncludeBodyHash,
                  label: 'Include body hash',
                  onChange: widget.onOauth1IncludeBodyHashChanged,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
