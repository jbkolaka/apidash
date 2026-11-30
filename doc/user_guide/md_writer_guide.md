# Carbon MD Writer

The Carbon MD Writer is a reusable component set plus a standalone demo target for writing and previewing Markdown.

## In the workspace

Open any request in the workspace and select the **Docs** tab. The editor starts at the top with the request name, method, and URL, and the rendered preview updates as you type. The tab uses a compact single-row toolbar so it fits beside the other request configuration panels.

## View modes

The pencil button switches to the editor, and the eye button switches to the Markdown preview. By default both panes are visible in split view; tap the active button again to return to split view.

## Run the standalone demo

```bash
flutter run -t lib/md_writer_main.dart
```

The app opens on `CMdWriterPage` with a source editor on one side and a rendered preview on the other. Narrow windows stack the two panes vertically.

## Components

- `CMdWriter` owns the source text, selection, and formatting actions.
- `CMdWriterToolbar` exposes Carbon icon-only buttons with tooltips.
- `CMdWriterPreview` renders Markdown with `flutter_markdown_plus`.

All colors come from `context.tokens`, and layout uses the shared `Spacing` values from `lib/core`.

## Formatting actions

| Button | Action |
| --- | --- |
| Heading | Prefixes the current line with `# ` |
| Bold | Wraps the selection with `**` |
| Italic | Wraps the selection with `*` |
| Link | Inserts `[text](url)` and selects the URL |
| Bulleted list | Prefixes selected lines with `- ` |
| Numbered list | Prefixes selected lines with `1. ` |
| Quote | Prefixes selected lines with `> ` |
| Code block | Inserts a fenced Dart code block |

Open/save and Markdown syntax highlighting are not part of this first component pass.
