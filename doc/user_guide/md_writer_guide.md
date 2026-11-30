# Carbon MD Writer

The Carbon MD Writer is a reusable component set plus a standalone demo target for writing and previewing Markdown.

## In the workspace

Open any request in the workspace and select the **Docs** tab. The editor opens at the top with the request name, method, and URL. The tab uses a compact single-row toolbar so it fits beside the other request configuration panels.

## View modes

One toggle button sits at the right end of the formatting toolbar, on the same row as the other icons. The writer opens in editor view: the button shows an eye to switch to preview, then changes to a pencil to return to editing. The editor and preview panes have no separate section headers.

## Run the standalone demo

```bash
flutter run -t lib/md_writer_main.dart
```

The app opens on `CMdWriterPage` in editor view; use the eye button in the toolbar to switch to the rendered preview.

## Components

- `CMdWriter` owns the source text, selection, view mode, and formatting actions.
- `CMdWriterToolbar` exposes Carbon icon-only formatting buttons plus one pencil/eye view toggle at the right end of the same row.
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
