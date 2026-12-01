part of '../work_space_config_tabs.dart';

extension AuthOauth2 on _AuthTabState {
  Widget _oauth2DropdownRow({
    required AppThemeTokens tokens,
    required String label,
    required String value,
    required bool isOpen,
    required VoidCallback onTap,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 1,
          child: Text(
            label,
            style: TypeScale.label01.copyWith(color: tokens.textSecondary),
          ),
        ),
        const SizedBox(width: Spacing.v8px05remSpacing03),
        Expanded(
          flex: 3,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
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
                    color: isOpen
                        ? tokens.borderInteractive
                        : tokens.borderSubtle01,
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        value,
                        overflow: TextOverflow.ellipsis,
                        style: TypeScale.bodyCompact01.copyWith(
                          color: tokens.textPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(width: Spacing.v8px05remSpacing03),
                    Icon(
                      CIcons.chevronDown,
                      size: 16,
                      color: tokens.iconSecondary,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _oauth2ToggleRow({
    required AppThemeTokens tokens,
    required String label,
    required bool value,
    required String description,
    required ValueChanged<bool> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: TypeScale.label01.copyWith(color: tokens.textSecondary),
              ),
            ),
            CToggle(
              size: CToggleSize.sm,
              value: value,
              showStatusLabel: false,
              onToggle: onChanged,
            ),
          ],
        ),
        const SizedBox(height: Spacing.v8px05remSpacing03),
        Text(
          description,
          style: TypeScale.caption01.copyWith(color: tokens.textSecondary),
        ),
      ],
    );
  }

  Widget _oauth2AdvancedContent(AppThemeTokens tokens) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(Spacing.v8px05remSpacing03),
          color: tokens.layer02,
          child: Row(
            children: [
              Icon(CIcons.information, size: 16, color: tokens.iconPrimary),
              const SizedBox(width: Spacing.v8px05remSpacing03),
              Expanded(
                child: Text(
                  'Learn more about configuration',
                  style: TypeScale.caption01.copyWith(
                    color: tokens.linkPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'oauth2-refresh-token-url',
          label: 'Refresh Token URL',
          value: widget.oauth2RefreshTokenUrl,
          hint: 'https://example.com/login/oauth/refresh_token',
          onChanged: widget.onOauth2RefreshTokenUrlChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _oauth2KeyValueTable(
          tokens: tokens,
          title: 'Auth Request',
          items: widget.oauth2AuthRequestParams,
          keyOptions: _AuthTabState._oauth2AuthRequestKeyOptions,
          showSendIn: false,
          onAdd: () => widget.onOauth2AuthRequestParamsChanged([
            ...widget.oauth2AuthRequestParams,
            const WorkspaceKeyValue(key: '', value: ''),
          ]),
          onChanged: (index, item) {
            final items = [...widget.oauth2AuthRequestParams];
            items[index] = item;
            widget.onOauth2AuthRequestParamsChanged(items);
          },
          onRemove: (index) {
            final items = [...widget.oauth2AuthRequestParams]..removeAt(index);
            widget.onOauth2AuthRequestParamsChanged(items);
          },
          onKeyMenuOpen: (index, context) {
            _oauth2AuthRequestKeyMenuIndex = index;
            _openOauth2AuthRequestKeyMenu(context);
          },
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _oauth2KeyValueTable(
          tokens: tokens,
          title: 'Token Request',
          items: widget.oauth2TokenRequestParams,
          showSendIn: true,
          onAdd: () => widget.onOauth2TokenRequestParamsChanged([
            ...widget.oauth2TokenRequestParams,
            const WorkspaceKeyValue(key: '', value: ''),
          ]),
          onChanged: (index, item) {
            final items = [...widget.oauth2TokenRequestParams];
            items[index] = item;
            widget.onOauth2TokenRequestParamsChanged(items);
          },
          onRemove: (index) {
            final items = [...widget.oauth2TokenRequestParams]..removeAt(index);
            widget.onOauth2TokenRequestParamsChanged(items);
          },
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _oauth2KeyValueTable(
          tokens: tokens,
          title: 'Refresh Request',
          items: widget.oauth2RefreshRequestParams,
          showSendIn: true,
          onAdd: () => widget.onOauth2RefreshRequestParamsChanged([
            ...widget.oauth2RefreshRequestParams,
            const WorkspaceKeyValue(key: '', value: ''),
          ]),
          onChanged: (index, item) {
            final items = [...widget.oauth2RefreshRequestParams];
            items[index] = item;
            widget.onOauth2RefreshRequestParamsChanged(items);
          },
          onRemove: (index) {
            final items = [...widget.oauth2RefreshRequestParams]
              ..removeAt(index);
            widget.onOauth2RefreshRequestParamsChanged(items);
          },
        ),
      ],
    );
  }

  Widget _oauth2KeyValueTable({
    required AppThemeTokens tokens,
    required String title,
    required List<WorkspaceKeyValue> items,
    required VoidCallback onAdd,
    required void Function(int index, WorkspaceKeyValue item) onChanged,
    required void Function(int index) onRemove,
    List<String>? keyOptions,
    bool showSendIn = false,
    void Function(int index, BuildContext context)? onKeyMenuOpen,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: TypeScale.label01.copyWith(
                  color: tokens.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            CButton(
              label: 'Add row',
              size: CButtonSize.sm,
              kind: CButtonKind.ghost,
              icon: Icon(CIcons.add, size: 14, color: tokens.iconInteractive),
              onTap: onAdd,
            ),
          ],
        ),
        const SizedBox(height: Spacing.v8px05remSpacing03),
        Row(
          children: [
            Expanded(
              flex: 2,
              child: Text(
                'Key',
                style: TypeScale.caption01.copyWith(
                  color: tokens.textSecondary,
                ),
              ),
            ),
            const SizedBox(width: Spacing.v8px05remSpacing03),
            Expanded(
              flex: 3,
              child: Text(
                'Value',
                style: TypeScale.caption01.copyWith(
                  color: tokens.textSecondary,
                ),
              ),
            ),
            if (showSendIn) ...[
              const SizedBox(width: Spacing.v8px05remSpacing03),
              Expanded(
                flex: 2,
                child: Text(
                  'Send In',
                  style: TypeScale.caption01.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: Spacing.v8px05remSpacing03),
        for (var index = 0; index < items.length; index++)
          _oauth2KeyValueRow(
            tokens: tokens,
            item: items[index],
            keyOptions: keyOptions,
            showSendIn: showSendIn,
            onChanged: (item) => onChanged(index, item),
            onRemove: () => onRemove(index),
            onKeyTap: keyOptions == null
                ? null
                : (context) {
                    onKeyMenuOpen?.call(index, context);
                  },
          ),
      ],
    );
  }

  Widget _oauth2KeyValueRow({
    required AppThemeTokens tokens,
    required WorkspaceKeyValue item,
    required ValueChanged<WorkspaceKeyValue> onChanged,
    required VoidCallback onRemove,
    List<String>? keyOptions,
    bool showSendIn = false,
    void Function(BuildContext context)? onKeyTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Spacing.v8px05remSpacing03),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: keyOptions == null
                ? _ControlledTextField(
                    initialValue: item.key,
                    semanticLabel: 'Key',
                    hint: 'Key',
                    onChanged: (value) => onChanged(item.copyWith(key: value)),
                  )
                : Builder(
                    builder: (context) => Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => onKeyTap?.call(context),
                        child: Container(
                          height: Spacing.v40px25remSpacing08,
                          padding: const EdgeInsets.symmetric(
                            horizontal: Spacing.v16px1remSpacing05,
                          ),
                          decoration: BoxDecoration(
                            color: tokens.field01,
                            border: Border.all(color: tokens.borderSubtle01),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  item.key.isEmpty ? 'Key' : item.key,
                                  overflow: TextOverflow.ellipsis,
                                  style: TypeScale.bodyCompact01.copyWith(
                                    color: item.key.isEmpty
                                        ? tokens.textPlaceholder
                                        : tokens.textPrimary,
                                  ),
                                ),
                              ),
                              Icon(
                                CIcons.chevronDown,
                                size: 16,
                                color: tokens.iconSecondary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
          ),
          const SizedBox(width: Spacing.v8px05remSpacing03),
          Expanded(
            flex: 3,
            child: _ControlledTextField(
              initialValue: item.value,
              semanticLabel: 'Value',
              hint: 'Value',
              onChanged: (value) => onChanged(item.copyWith(value: value)),
            ),
          ),
          if (showSendIn) ...[
            const SizedBox(width: Spacing.v8px05remSpacing03),
            Expanded(
              flex: 2,
              child: _ControlledTextField(
                initialValue: item.sendIn ?? '',
                semanticLabel: 'Send In',
                hint: 'Send In',
                onChanged: (value) => onChanged(item.copyWith(sendIn: value)),
              ),
            ),
          ],
          const SizedBox(width: Spacing.v8px05remSpacing03),
          SizedBox(
            width: 14,
            height: 14,
            child: InkWell(
              onTap: onRemove,
              child: Icon(CIcons.close, size: 14, color: tokens.iconSecondary),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _openOauth2TokenMenu(BuildContext context) async {
    if (_isOauth2TokenMenuOpen) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset(0, renderBox.size.height));
    setState(() => _isOauth2TokenMenuOpen = true);
    try {
      await CMenu.showAtPosition<String>(
        context: context,
        position: position,
        props: CMenuProps(
          items: const [
            CMenuItem(label: 'Available Tokens', value: 'Available Tokens'),
          ],
          size: CMenuSize.sm,
          minWidth: Breakpoint.asideLeftMinWidth,
          maxWidth: Breakpoint.asideLeftMinWidth,
          onSelect: (_) {},
        ),
      );
    } finally {
      if (mounted) setState(() => _isOauth2TokenMenuOpen = false);
    }
  }

  Future<void> _openOauth2GrantTypeMenu(BuildContext context) async {
    if (_isOauth2GrantTypeMenuOpen) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset(0, renderBox.size.height));
    setState(() => _isOauth2GrantTypeMenuOpen = true);
    try {
      await CMenu.showAtPosition<WorkspaceOAuth2GrantType>(
        context: context,
        position: position,
        props: CMenuProps(
          items: [
            for (final type in WorkspaceOAuth2GrantType.values)
              CMenuItem(label: type.label, value: type),
          ],
          size: CMenuSize.sm,
          minWidth: Breakpoint.asideLeftMinWidth,
          maxWidth: Breakpoint.asideLeftMinWidth,
          onSelect: (value) {
            if (value is WorkspaceOAuth2GrantType) {
              widget.onOauth2GrantTypeChanged(value);
            }
          },
        ),
      );
    } finally {
      if (mounted) setState(() => _isOauth2GrantTypeMenuOpen = false);
    }
  }

  Future<void> _openOauth2ClientAuthenticationMenu(BuildContext context) async {
    if (_isOauth2ClientAuthenticationMenuOpen) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset(0, renderBox.size.height));
    setState(() => _isOauth2ClientAuthenticationMenuOpen = true);
    try {
      await CMenu.showAtPosition<WorkspaceOAuth2ClientAuthentication>(
        context: context,
        position: position,
        props: CMenuProps(
          items: [
            for (final type in WorkspaceOAuth2ClientAuthentication.values)
              CMenuItem(label: type.label, value: type),
          ],
          size: CMenuSize.sm,
          minWidth: Breakpoint.asideLeftMinWidth,
          maxWidth: Breakpoint.asideLeftMinWidth,
          onSelect: (value) {
            if (value is WorkspaceOAuth2ClientAuthentication) {
              widget.onOauth2ClientAuthenticationChanged(value);
            }
          },
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isOauth2ClientAuthenticationMenuOpen = false);
      }
    }
  }

  Future<void> _openOauth2AuthRequestKeyMenu(BuildContext context) async {
    if (_isOauth2AuthRequestKeyMenuOpen) return;
    final index = _oauth2AuthRequestKeyMenuIndex;
    if (index < 0 || index >= widget.oauth2AuthRequestParams.length) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset(0, renderBox.size.height));
    setState(() => _isOauth2AuthRequestKeyMenuOpen = true);
    try {
      await CMenu.showAtPosition<String>(
        context: context,
        position: position,
        props: CMenuProps(
          items: [
            for (final key in _AuthTabState._oauth2AuthRequestKeyOptions)
              CMenuItem(label: key, value: key),
          ],
          size: CMenuSize.sm,
          searchable: true,
          searchLabel: 'Search keys',
          searchPlaceholder: 'Search...',
          minWidth: Breakpoint.asideLeftMinWidth,
          maxWidth: Breakpoint.asideLeftMinWidth,
          onSelect: (value) {
            if (value is String) {
              final items = [...widget.oauth2AuthRequestParams];
              if (index < items.length) {
                items[index] = items[index].copyWith(key: value);
                widget.onOauth2AuthRequestParamsChanged(items);
              }
            }
          },
        ),
      );
    } finally {
      if (mounted) setState(() => _isOauth2AuthRequestKeyMenuOpen = false);
    }
  }


}
