part of 'work_space_config_tabs.dart';

class _DocsTab extends StatelessWidget {
  const _DocsTab({required this.request});

  final WorkspaceRequest request;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Spacing.v16px1remSpacing05),
      child: CMdWriter(
        key: ValueKey(request.id),
        initialMarkdown: _initialDocs(request),
        compact: true,
      ),
    );
  }

  String _initialDocs(WorkspaceRequest request) {
    return '# ${request.name}\n\n'
        '${request.method} `${request.url}`\n\n'
        'Add a description for this request so your team knows what it does.\n';
  }
}

