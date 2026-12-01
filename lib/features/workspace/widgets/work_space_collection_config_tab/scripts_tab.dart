part of 'work_space_config_tabs.dart';

class _ScriptsTab extends StatefulWidget {
  const _ScriptsTab();

  @override
  State<_ScriptsTab> createState() => _ScriptsTabState();
}

class _ScriptsTabState extends State<_ScriptsTab> {
  final TextEditingController _preRequestController = TextEditingController();
  final TextEditingController _postResponseController = TextEditingController();

  @override
  void dispose() {
    _preRequestController.dispose();
    _postResponseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(Spacing.v16px1remSpacing05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Scripts',
            style: TypeScale.heading03.copyWith(color: tokens.textPrimary),
          ),
          const SizedBox(height: Spacing.v16px1remSpacing05),
          Text(
            'Pre-request',
            style: TypeScale.label01.copyWith(
              color: tokens.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: Spacing.v8px05remSpacing03),
          _ScriptBox(
            controller: _preRequestController,
            hint: '// Runs before the request is sent',
          ),
          const SizedBox(height: Spacing.v16px1remSpacing05),
          Text(
            'Post-response',
            style: TypeScale.label01.copyWith(
              color: tokens.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: Spacing.v8px05remSpacing03),
          _ScriptBox(
            controller: _postResponseController,
            hint: '// Runs after the response is received',
          ),
        ],
      ),
    );
  }
}

class _ScriptBox extends StatelessWidget {
  const _ScriptBox({required this.controller, required this.hint});

  final TextEditingController controller;
  final String hint;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Container(
      height: 96,
      padding: const EdgeInsets.all(Spacing.v8px05remSpacing03),
      decoration: BoxDecoration(
        color: tokens.field01,
        border: Border.all(color: tokens.borderSubtle01),
      ),
      child: TextField(
        controller: controller,
        maxLines: null,
        expands: true,
        style: TypeScale.bodyCompact01.copyWith(color: tokens.textPrimary),
        cursorColor: tokens.textPrimary,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
          hintStyle: TypeScale.bodyCompact01.copyWith(
            color: tokens.textPlaceholder,
          ),
        ),
      ),
    );
  }
}

