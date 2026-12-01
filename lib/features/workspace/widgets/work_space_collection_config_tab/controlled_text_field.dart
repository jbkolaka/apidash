part of 'work_space_config_tabs.dart';

class _ControlledTextField extends StatefulWidget {
  const _ControlledTextField({
    super.key,
    required this.initialValue,
    required this.semanticLabel,
    required this.hint,
    required this.onChanged,
    this.obscureText = false,
  });

  final String initialValue;
  final String semanticLabel;
  final String hint;
  final ValueChanged<String> onChanged;
  final bool obscureText;

  @override
  State<_ControlledTextField> createState() => _ControlledTextFieldState();
}

class _ControlledTextFieldState extends State<_ControlledTextField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CTextField(
      controller: _controller,
      semanticLabel: widget.semanticLabel,
      hint: widget.hint,
      obscureText: widget.obscureText,
      onChanged: widget.onChanged,
    );
  }
}

