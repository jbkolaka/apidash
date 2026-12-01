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


}
