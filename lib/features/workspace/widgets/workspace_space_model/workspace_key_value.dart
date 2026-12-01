import 'package:flutter/material.dart';

@immutable
class WorkspaceKeyValue {
  const WorkspaceKeyValue({
    required this.key,
    required this.value,
    this.enabled = true,
    this.sendIn,
  });

  final String key;
  final String value;
  final bool enabled;
  final String? sendIn;

  WorkspaceKeyValue copyWith({
    String? key,
    String? value,
    bool? enabled,
    String? sendIn,
  }) {
    return WorkspaceKeyValue(
      key: key ?? this.key,
      value: value ?? this.value,
      enabled: enabled ?? this.enabled,
      sendIn: sendIn ?? this.sendIn,
    );
  }
}

