import 'workspace_request.dart';

class WorkspaceCollection {
  const WorkspaceCollection({required this.name, required this.requests});

  final String name;
  final List<WorkspaceRequest> requests;
}

