part of '../work_space_config_tabs.dart';

extension AuthMenus on _AuthTabState {
  Widget _buildTrigger(BuildContext context, AppThemeTokens tokens) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _openAuthMenu(context),
        hoverColor: tokens.layerHover01,
        child: Container(
          width: 280,
          height: Spacing.v40px25remSpacing08,
          padding: const EdgeInsets.symmetric(
            horizontal: Spacing.v16px1remSpacing05,
          ),
          decoration: BoxDecoration(
            color: tokens.field01,
            border: Border.all(
              color: _isAuthMenuOpen
                  ? tokens.borderInteractive
                  : tokens.borderSubtle01,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  widget.authType.label,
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

  Future<void> _openAuthMenu(BuildContext context) async {
    if (_isAuthMenuOpen) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset(0, renderBox.size.height));
    setState(() => _isAuthMenuOpen = true);
    try {
      await CMenu.showAtPosition<WorkspaceAuthType>(
        context: context,
        position: position,
        props: CMenuProps(
          items: _authMenuEntries(),
          size: CMenuSize.sm,
          minWidth: 280,
          maxWidth: 280,
          onSelect: (value) {
            if (value is WorkspaceAuthType) {
              widget.onAuthTypeChanged(value);
            }
          },
        ),
      );
    } finally {
      if (mounted) setState(() => _isAuthMenuOpen = false);
    }
  }

  List<CMenuEntry> _authMenuEntries() {
    final entries = <CMenuEntry>[
      for (final type in _AuthTabState._standardTypes) _authMenuItem(type),
      const CMenuDivider(),
      for (final type in _AuthTabState._vendorTypes) _authMenuItem(type),
      const CMenuDivider(),
      _authMenuItem(WorkspaceAuthType.none),
    ];
    return entries;
  }

  CMenuItem _authMenuItem(WorkspaceAuthType type) {
    return CMenuItem(label: type.label, value: type);
  }

  Widget _apiKeyAddToRow(AppThemeTokens tokens) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 1,
          child: Text(
            'Add to',
            style: TypeScale.label01.copyWith(color: tokens.textSecondary),
          ),
        ),
        const SizedBox(width: Spacing.v8px05remSpacing03),
        Expanded(
          flex: 3,
          child: Builder(
            builder: (context) => _buildApiKeyAddToTrigger(context, tokens),
          ),
        ),
      ],
    );
  }

  Widget _buildApiKeyAddToTrigger(BuildContext context, AppThemeTokens tokens) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _openApiKeyAddToMenu(context),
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
              color: _isApiKeyMenuOpen
                  ? tokens.borderInteractive
                  : tokens.borderSubtle01,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  widget.apiKeyAddTo.label,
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

  Future<void> _openApiKeyAddToMenu(BuildContext context) async {
    if (_isApiKeyMenuOpen) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset(0, renderBox.size.height));
    setState(() => _isApiKeyMenuOpen = true);
    try {
      await CMenu.showAtPosition<WorkspaceApiKeyAddTo>(
        context: context,
        position: position,
        props: CMenuProps(
          items: [
            _apiKeyAddToMenuItem(WorkspaceApiKeyAddTo.header),
            _apiKeyAddToMenuItem(WorkspaceApiKeyAddTo.queryParam),
          ],
          size: CMenuSize.sm,
          minWidth: Breakpoint.asideLeftMinWidth,
          maxWidth: Breakpoint.asideLeftMinWidth,
          onSelect: (value) {
            if (value is WorkspaceApiKeyAddTo) {
              widget.onApiKeyAddToChanged(value);
            }
          },
        ),
      );
    } finally {
      if (mounted) setState(() => _isApiKeyMenuOpen = false);
    }
  }

  CMenuItem _apiKeyAddToMenuItem(WorkspaceApiKeyAddTo location) {
    return CMenuItem(label: location.label, value: location);
  }


}
