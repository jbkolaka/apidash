import 'package:flutter/material.dart';
import '../../../../core/carbon.dart';
import 'enums.dart';
import 'workspace_collection.dart';
import 'workspace_environment.dart';
import 'workspace_key_value.dart';
import 'workspace_request.dart';
import 'workspace_response.dart';


Color workspaceMethodColor(String method, AppThemeTokens tokens) {
  return switch (method.toUpperCase()) {
    'GET' => tokens.supportSuccess,
    'POST' => tokens.supportWarning,
    'PUT' => tokens.supportInfo,
    'DELETE' => tokens.supportError,
    'PATCH' => tokens.linkPrimary,
    _ => tokens.textSecondary,
  };
}

Color workspaceStatusColor(int statusCode, AppThemeTokens tokens) {
  if (statusCode >= 200 && statusCode < 300) return tokens.supportSuccess;
  if (statusCode >= 300 && statusCode < 400) return tokens.supportInfo;
  if (statusCode >= 400 && statusCode < 500) return tokens.supportWarning;
  return tokens.supportError;
}

List<WorkspaceRequest> workspaceSeedRequests() {
  return [
    WorkspaceRequest(
      id: 'req-get-users',
      name: 'Get Users List',
      method: 'GET',
      url: 'https://jsonplaceholder.typicode.com/users',
      authType: WorkspaceAuthType.akamaiEdgegrid,
      queryParams: const [
        WorkspaceKeyValue(key: 'page', value: '1'),
        WorkspaceKeyValue(key: 'limit', value: '10'),
      ],
      headers: const [
        WorkspaceKeyValue(key: 'Accept', value: 'application/json'),
        WorkspaceKeyValue(key: 'Cache-Control', value: 'no-cache'),
        WorkspaceKeyValue(key: 'Content-Type', value: 'application/json'),
        WorkspaceKeyValue(key: 'User-Agent', value: 'API Dash Workspace'),
        WorkspaceKeyValue(key: 'X-Api-Version', value: 'v1'),
        WorkspaceKeyValue(key: 'X-Request-Id', value: 'req-get-users'),
        WorkspaceKeyValue(key: 'Accept-Language', value: 'en-US'),
      ],
    ),
    WorkspaceRequest(
      id: 'req-create-user',
      name: 'Create User',
      method: 'POST',
      url: 'https://jsonplaceholder.typicode.com/users',
      bodyType: WorkspaceBodyType.json,
      rawBody: '{\n  "name": "Jane Doe",\n  "username": "jdoe"\n}',
    ),
    WorkspaceRequest(
      id: 'req-get-posts',
      name: 'Get Posts',
      method: 'GET',
      url: 'https://jsonplaceholder.typicode.com/posts',
    ),
    WorkspaceRequest(
      id: 'req-delete-post',
      name: 'Delete Post',
      method: 'DELETE',
      url: 'https://jsonplaceholder.typicode.com/posts/1',
    ),
  ];
}

WorkspaceRequest workspaceVaultAuthRequest() {
  return const WorkspaceRequest(
    id: 'hist-vault-auth',
    name: 'Vault Auth',
    method: 'POST',
    url: 'http://127.0.0.1:10534/oauth/token',
  );
}

List<WorkspaceCollection> workspaceSeedCollections(
  List<WorkspaceRequest> requests,
) {
  return [WorkspaceCollection(name: 'Core Services API', requests: requests)];
}

List<WorkspaceEnvironment> workspaceSeedEnvironments() {
  return const [
    WorkspaceEnvironment(name: 'Production', variables: 2),
    WorkspaceEnvironment(name: 'Staging', variables: 1),
  ];
}

WorkspaceResponse workspaceSampleResponse() {
  return const WorkspaceResponse(
    statusCode: 200,
    statusMessage: 'OK',
    timeMs: 142,
    size: '1.8 KB',
    body:
        '[\n'
        '  {\n'
        '    "id": 1,\n'
        '    "name": "Leanne Graham",\n'
        '    "username": "Bret",\n'
        '    "email": "Sincere@april.biz"\n'
        '  },\n'
        '  {\n'
        '    "id": 2,\n'
        '    "name": "Ervin Howell",\n'
        '    "username": "Antonette",\n'
        '    "email": "Shanna@melissa.tv"\n'
        '  }\n'
        ']',
    headers: {
      'content-type': 'application/json; charset=utf-8',
      'server': 'cloudflare',
      'x-powered-by': 'Express',
    },
  );
}
