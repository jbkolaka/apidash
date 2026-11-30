import 'package:flutter/material.dart';

import '../../../core/carbon.dart' hide Theme;

/// Resizable three-pane workspace layout driven by flex parts.
///
/// Dragging converts pixel movement into parts of 100. The workbench absorbs
/// the remaining parts, so the left collections panel and right AI shell keep
/// their relative widths without hard-coded pixel bounds.
class WorkspacePanelLayout extends StatefulWidget {
  const WorkspacePanelLayout({
    super.key,
    required this.collections,
    required this.workbench,
    required this.aiShell,
    required this.showCollections,
    required this.showAiShell,
    required this.isAiShellMaximized,
  });

  final Widget collections;
  final Widget workbench;
  final Widget aiShell;
  final bool showCollections;
  final bool showAiShell;
  final bool isAiShellMaximized;

  @override
  State<WorkspacePanelLayout> createState() => _WorkspacePanelLayoutState();
}

class _WorkspacePanelLayoutState extends State<WorkspacePanelLayout> {
  static const _totalParts = 100;
  static const _baseMinSideParts = 20;
  static const _minWorkbenchParts = 20;
  static const _defaultCollectionsParts = 24;
  static const _defaultAiShellParts = 28;

  final ValueNotifier<_PanelParts> _parts = ValueNotifier(
    const _PanelParts(
      collections: _defaultCollectionsParts,
      aiShell: _defaultAiShellParts,
    ),
  );

  double _availablePanelWidth = 0;
  int _minSideParts = _baseMinSideParts;

  @override
  void dispose() {
    _parts.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final handleCount =
            (widget.showCollections ? 1 : 0) + (widget.showAiShell ? 1 : 0);
        _availablePanelWidth =
            (constraints.maxWidth -
                    handleCount * CResizeHandleStyles.hitThickness)
                .clamp(0.0, double.infinity);
        final partWidth = _availablePanelWidth / _totalParts;
        _minSideParts = partWidth > 0
            ? (Breakpoint.asideLeftMinWidth / partWidth).ceil()
            : _baseMinSideParts;

        if (widget.isAiShellMaximized) return widget.aiShell;

        return ValueListenableBuilder<_PanelParts>(
          valueListenable: _parts,
          builder: (context, parts, _) {
            final collectionsParts = widget.showCollections
                ? _clampSideParts(
                    parts.collections,
                    widget.showAiShell ? parts.aiShell : 0,
                  )
                : 0;
            final aiShellParts = widget.showAiShell
                ? _clampSideParts(
                    parts.aiShell,
                    widget.showCollections ? collectionsParts : 0,
                  )
                : 0;
            final workbenchParts =
                _totalParts - collectionsParts - aiShellParts;

            return Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (widget.showCollections)
                  Expanded(flex: collectionsParts, child: widget.collections),
                if (widget.showCollections)
                  CResizeHandle(
                    key: const Key('workspace-collections-resize-handle'),
                    direction: CResizeHandleDirection.horizontal,
                    semanticLabel: 'Resize collections panel',
                    onDrag: _dragCollections,
                  ),
                Expanded(flex: workbenchParts, child: widget.workbench),
                if (widget.showAiShell) ...[
                  CResizeHandle(
                    key: const Key('workspace-ai-shell-resize-handle'),
                    direction: CResizeHandleDirection.horizontal,
                    semanticLabel: 'Resize AI shell',
                    onDrag: _dragAiShell,
                  ),
                  Expanded(flex: aiShellParts, child: widget.aiShell),
                ],
              ],
            );
          },
        );
      },
    );
  }

  void _dragCollections(double delta) {
    _updateParts(collectionsDelta: _partsFromDrag(delta));
  }

  void _dragAiShell(double delta) {
    _updateParts(aiShellDelta: -_partsFromDrag(delta));
  }

  int _partsFromDrag(double delta) {
    if (_availablePanelWidth <= 0) return 0;
    return (delta / (_availablePanelWidth / _totalParts)).round();
  }

  void _updateParts({int collectionsDelta = 0, int aiShellDelta = 0}) {
    final current = _parts.value;
    final next = _PanelParts(
      collections: _clampSideParts(
        current.collections + collectionsDelta,
        widget.showAiShell ? current.aiShell : 0,
      ),
      aiShell: _clampSideParts(
        current.aiShell + aiShellDelta,
        widget.showCollections ? current.collections : 0,
      ),
    );
    if (next != current) _parts.value = next;
  }

  int _clampSideParts(int value, int otherVisibleParts) {
    final rawUpperBound = _totalParts - _minWorkbenchParts - otherVisibleParts;
    final upperBound = rawUpperBound < 0
        ? 0
        : rawUpperBound > _totalParts
        ? _totalParts
        : rawUpperBound;
    final lowerBound = _minSideParts > upperBound ? upperBound : _minSideParts;
    if (value < lowerBound) return lowerBound;
    if (value > upperBound) return upperBound;
    return value;
  }
}

@immutable
class _PanelParts {
  const _PanelParts({required this.collections, required this.aiShell});

  final int collections;
  final int aiShell;

  @override
  bool operator ==(Object other) =>
      other is _PanelParts &&
      other.collections == collections &&
      other.aiShell == aiShell;

  @override
  int get hashCode => Object.hash(collections, aiShell);
}
