# Carbon MD Writer

The Carbon MD Writer is a reusable component set plus a standalone demo target for writing and previewing Markdown.

## In the workspace

Open any request in the workspace and select the **Docs** tab. The rendered Markdown preview opens first, seeded from the request name, method, and URL. Tap the pencil to edit it. The tab uses a compact single-row toolbar so it fits beside the other request configuration panels.

## View modes

One toggle button sits at the right end of the toolbar row. The writer opens in preview view, where the formatting icons are hidden, the surrounding borders are removed, and the button shows a pencil. Tap it to enter editor view: the formatting icons and borders return, and the button changes to an eye. The editor and preview panes have no separate section headers.

## Run the standalone demo

```bash
flutter run -t lib/md_writer_main.dart
```

The app opens on `CMdWriterPage` in preview view; use the pencil button in the toolbar to switch to the editor.

## Components

- `CMdWriter` owns the source text, selection, view mode, and formatting actions.
- `CMdWriterToolbar` exposes one pencil/eye view toggle at the right end of the row and shows the Carbon formatting buttons only in editor view.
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
