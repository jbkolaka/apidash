part of '../work_space_config_tabs.dart';

extension AuthAkamai on _AuthTabState {
  Widget _akamaiAdvancedContent(AppThemeTokens tokens) {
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
          keyPrefix: 'akamai-nonce',
          label: 'Nonce',
          value: widget.akamaiNonce,
          onChanged: widget.onAkamaiNonceChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'akamai-timestamp',
          label: 'Timestamp',
          value: widget.akamaiTimestamp,
          onChanged: widget.onAkamaiTimestampChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'akamai-base-url',
          label: 'Base URL',
          value: widget.akamaiBaseUrl,
          onChanged: widget.onAkamaiBaseUrlChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'akamai-headers-to-sign',
          label: 'Headers to Sign',
          value: widget.akamaiHeadersToSign,
          onChanged: widget.onAkamaiHeadersToSignChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              flex: 1,
              child: Text(
                'Max Body Size',
                style: TypeScale.label01.copyWith(color: tokens.textSecondary),
              ),
            ),
            const SizedBox(width: Spacing.v8px05remSpacing03),
            Expanded(
              flex: 3,
              child: Row(
                children: [
                  Expanded(
                    child: _ControlledTextField(
                      key: ValueKey(
                        'akamai-max-body-size-${widget.akamaiMaxBodySize}',
                      ),
                      initialValue: widget.akamaiMaxBodySize,
                      semanticLabel: 'Max Body Size',
                      hint: 'Max Body Size',
                      onChanged: widget.onAkamaiMaxBodySizeChanged,
                    ),
                  ),
                  const SizedBox(width: Spacing.v8px05remSpacing03),
                  Text(
                    'bytes',
                    style: TypeScale.bodyCompact01.copyWith(
                      color: tokens.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAkamaiEdgegridForm(AppThemeTokens tokens) {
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
                keyPrefix: 'akamai-access-token',
                label: 'Access Token',
                value: widget.akamaiAccessToken,
                onChanged: widget.onAkamaiAccessTokenChanged,
              ),
              const SizedBox(height: Spacing.v16px1remSpacing05),
              _credentialFieldRow(
                tokens: tokens,
                keyPrefix: 'akamai-client-token',
                label: 'Client Token',
                value: widget.akamaiClientToken,
                onChanged: widget.onAkamaiClientTokenChanged,
              ),
              const SizedBox(height: Spacing.v16px1remSpacing05),
              _credentialFieldRow(
                tokens: tokens,
                keyPrefix: 'akamai-client-secret',
                label: 'Client Secret',
                value: widget.akamaiClientSecret,
                obscureText: true,
                onChanged: widget.onAkamaiClientSecretChanged,
              ),
              const SizedBox(height: Spacing.v24px15remSpacing06),
              CAccordion(
                props: CAccordionProps(
                  size: CAccordionSize.sm,
                  items: [
                    CAccordionItem(
                      title: 'Advanced configuration',
                      content: _akamaiAdvancedContent(tokens),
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
