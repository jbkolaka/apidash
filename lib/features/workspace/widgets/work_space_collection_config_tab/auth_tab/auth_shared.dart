part of '../work_space_config_tabs.dart';

extension AuthShared on _AuthTabState {
  Widget _credentialFieldRow({
    required AppThemeTokens tokens,
    required String keyPrefix,
    required String label,
    required String value,
    required ValueChanged<String> onChanged,
    String? hint,
    bool obscureText = false,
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
          child: _ControlledTextField(
            key: ValueKey('$keyPrefix-${label.toLowerCase()}-$value'),
            initialValue: value,
            semanticLabel: label,
            hint: hint ?? label,
            obscureText: obscureText,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildBasicAuthForm(AppThemeTokens tokens) {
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
                keyPrefix: 'basic',
                label: 'Username',
                value: widget.username,
                onChanged: widget.onUsernameChanged,
              ),
              const SizedBox(height: Spacing.v16px1remSpacing05),
              _credentialFieldRow(
                tokens: tokens,
                keyPrefix: 'basic',
                label: 'Password',
                value: widget.password,
                obscureText: true,
                onChanged: widget.onPasswordChanged,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBearerTokenForm(AppThemeTokens tokens) {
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
                keyPrefix: 'bearer',
                label: 'Token',
                value: widget.token,
                hint: 'Paste bearer token here',
                onChanged: widget.onTokenChanged,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildApiKeyForm(AppThemeTokens tokens) {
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
                keyPrefix: 'api-key-name',
                label: 'Key',
                value: widget.apiKeyName,
                onChanged: widget.onApiKeyNameChanged,
              ),
              const SizedBox(height: Spacing.v16px1remSpacing05),
              _credentialFieldRow(
                tokens: tokens,
                keyPrefix: 'api-key-value',
                label: 'Value',
                value: widget.apiKeyValue,
                onChanged: widget.onApiKeyValueChanged,
              ),
              const SizedBox(height: Spacing.v16px1remSpacing05),
              _apiKeyAddToRow(tokens),
            ],
          ),
        ),
      ),
    );
  }
}
