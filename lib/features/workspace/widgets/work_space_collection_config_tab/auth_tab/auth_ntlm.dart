part of '../work_space_config_tabs.dart';

extension AuthNtlm on _AuthTabState {
  Widget _ntlmAdvancedContent(AppThemeTokens tokens) {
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
          keyPrefix: 'ntlm-domain',
          label: 'Domain',
          value: widget.ntlmDomain,
          hint: 'e.g. example.com',
          onChanged: widget.onNtlmDomainChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'ntlm-workstation',
          label: 'Workstation',
          value: widget.ntlmWorkstation,
          hint: 'e.g. John-PC',
          onChanged: widget.onNtlmWorkstationChanged,
        ),
      ],
    );
  }

  Widget _buildNtlmAuthenticationForm(AppThemeTokens tokens) {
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
                keyPrefix: 'ntlm-username',
                label: 'Username',
                value: widget.ntlmUsername,
                onChanged: widget.onNtlmUsernameChanged,
              ),
              const SizedBox(height: Spacing.v16px1remSpacing05),
              _credentialFieldRow(
                tokens: tokens,
                keyPrefix: 'ntlm-password',
                label: 'Password',
                value: widget.ntlmPassword,
                obscureText: true,
                onChanged: widget.onNtlmPasswordChanged,
              ),
              const SizedBox(height: Spacing.v24px15remSpacing06),
              CAccordion(
                props: CAccordionProps(
                  size: CAccordionSize.sm,
                  items: [
                    CAccordionItem(
                      title: 'Advanced configuration',
                      content: _ntlmAdvancedContent(tokens),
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
