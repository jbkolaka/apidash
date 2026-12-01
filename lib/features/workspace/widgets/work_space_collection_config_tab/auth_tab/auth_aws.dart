part of '../work_space_config_tabs.dart';

extension AuthAws on _AuthTabState {
  Widget _awsAdvancedContent(AppThemeTokens tokens) {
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
          keyPrefix: 'aws-region',
          label: 'AWS Region',
          value: widget.awsRegion,
          hint: 'e.g. us-east-1',
          onChanged: widget.onAwsRegionChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'aws-service-name',
          label: 'Service Name',
          value: widget.awsServiceName,
          hint: 'e.g. s3',
          onChanged: widget.onAwsServiceNameChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'aws-session-token',
          label: 'Session Token',
          value: widget.awsSessionToken,
          onChanged: widget.onAwsSessionTokenChanged,
        ),
      ],
    );
  }

  Future<void> _openAwsSignatureSourceMenu(BuildContext context) async {
    if (_isAwsSignatureSourceMenuOpen) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset(0, renderBox.size.height));
    setState(() => _isAwsSignatureSourceMenuOpen = true);
    try {
      await CMenu.showAtPosition<WorkspaceAwsSignatureSource>(
        context: context,
        position: position,
        props: CMenuProps(
          items: [
            for (final source in WorkspaceAwsSignatureSource.values)
              CMenuItem(label: source.label, value: source),
          ],
          size: CMenuSize.sm,
          minWidth: Breakpoint.asideLeftMinWidth,
          maxWidth: Breakpoint.asideLeftMinWidth,
          onSelect: (value) {
            if (value is WorkspaceAwsSignatureSource) {
              widget.onAwsSignatureSourceChanged(value);
            }
          },
        ),
      );
    } finally {
      if (mounted) setState(() => _isAwsSignatureSourceMenuOpen = false);
    }
  }

  Widget _buildAwsSignatureForm(AppThemeTokens tokens) {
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
                  label: 'Source',
                  value: widget.awsSignatureSource.label,
                  isOpen: _isAwsSignatureSourceMenuOpen,
                  onTap: () => _openAwsSignatureSourceMenu(context),
                ),
              ),
              const SizedBox(height: Spacing.v16px1remSpacing05),
              _credentialFieldRow(
                tokens: tokens,
                keyPrefix: 'aws-access-key',
                label: 'AccessKey',
                value: widget.awsAccessKey,
                onChanged: widget.onAwsAccessKeyChanged,
              ),
              const SizedBox(height: Spacing.v16px1remSpacing05),
              _credentialFieldRow(
                tokens: tokens,
                keyPrefix: 'aws-secret-key',
                label: 'SecretKey',
                value: widget.awsSecretKey,
                obscureText: true,
                onChanged: widget.onAwsSecretKeyChanged,
              ),
              const SizedBox(height: Spacing.v24px15remSpacing06),
              CAccordion(
                props: CAccordionProps(
                  size: CAccordionSize.sm,
                  items: [
                    CAccordionItem(
                      title: 'Advanced configuration',
                      content: _awsAdvancedContent(tokens),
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
