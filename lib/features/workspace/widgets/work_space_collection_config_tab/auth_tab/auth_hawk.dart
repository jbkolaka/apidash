part of '../work_space_config_tabs.dart';

extension AuthHawk on _AuthTabState {
  Widget _hawkAdvancedContent(AppThemeTokens tokens) {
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
          keyPrefix: 'hawk-user',
          label: 'user',
          value: widget.hawkUser,
          onChanged: widget.onHawkUserChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'hawk-nano',
          label: 'nano',
          value: widget.hawkNano,
          onChanged: widget.onHawkNanoChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'hawk-ext',
          label: 'ext',
          value: widget.hawkExt,
          onChanged: widget.onHawkExtChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'hawk-appdig',
          label: 'appdig',
          value: widget.hawkAppDig,
          onChanged: widget.onHawkAppDigChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'hawk-timestamp',
          label: 'Time stamp',
          value: widget.hawkTimestamp,
          onChanged: widget.onHawkTimestampChanged,
        ),
      ],
    );
  }

  Widget _hawkAlgorithmRow(AppThemeTokens tokens) {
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
            builder: (context) => _buildHawkAlgorithmTrigger(context, tokens),
          ),
        ),
      ],
    );
  }

  Widget _buildHawkAlgorithmTrigger(
    BuildContext context,
    AppThemeTokens tokens,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _openHawkAlgorithmMenu(context),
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
              color: _isHawkAlgorithmMenuOpen
                  ? tokens.borderInteractive
                  : tokens.borderSubtle01,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  widget.hawkAlgorithm.label,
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

  Future<void> _openHawkAlgorithmMenu(BuildContext context) async {
    if (_isHawkAlgorithmMenuOpen) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset(0, renderBox.size.height));
    setState(() => _isHawkAlgorithmMenuOpen = true);
    try {
      await CMenu.showAtPosition<WorkspaceHawkAlgorithm>(
        context: context,
        position: position,
        props: CMenuProps(
          items: [
            for (final algorithm in WorkspaceHawkAlgorithm.values)
              CMenuItem(label: algorithm.label, value: algorithm),
          ],
          size: CMenuSize.sm,
          minWidth: Breakpoint.asideLeftMinWidth,
          maxWidth: Breakpoint.asideLeftMinWidth,
          onSelect: (value) {
            if (value is WorkspaceHawkAlgorithm) {
              widget.onHawkAlgorithmChanged(value);
            }
          },
        ),
      );
    } finally {
      if (mounted) setState(() => _isHawkAlgorithmMenuOpen = false);
    }
  }

  Widget _buildHawkAuthenticationForm(AppThemeTokens tokens) {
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
                keyPrefix: 'hawk',
                label: 'Hawk Auth ID',
                value: widget.hawkAuthId,
                onChanged: widget.onHawkAuthIdChanged,
              ),
              const SizedBox(height: Spacing.v16px1remSpacing05),
              _credentialFieldRow(
                tokens: tokens,
                keyPrefix: 'hawk',
                label: 'Hawk Auth Key',
                value: widget.hawkAuthKey,
                onChanged: widget.onHawkAuthKeyChanged,
              ),
              const SizedBox(height: Spacing.v16px1remSpacing05),
              _hawkAlgorithmRow(tokens),
              const SizedBox(height: Spacing.v16px1remSpacing05),
              CAccordion(
                props: CAccordionProps(
                  size: CAccordionSize.sm,
                  items: [
                    CAccordionItem(
                      title: 'Advanced configuration',
                      content: _hawkAdvancedContent(tokens),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: Spacing.v16px1remSpacing05),
              Align(
                alignment: Alignment.centerLeft,
                child: CCheckbox(
                  value: widget.hawkIncludePayloadHash,
                  label: 'Include payload hash',
                  onChange: widget.onHawkIncludePayloadHashChanged,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
