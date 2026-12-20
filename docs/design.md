# Design

**Goal:** create a new file (txt, md, docx, xlsx, pptx) from the right-click menu on a Finder folder background.

## Approaches

| Option | Empty folder area | Trade-off |
|---|---|---|
| Finder Sync extension (chosen) | yes | must be enabled once |
| Automator Quick Action | no, needs a selection | simplest, does not meet the goal |
| Third-party app | varies | no code, external software |

## Decisions

- The sandboxed extension writes the file itself. A URL-scheme handoff to the app was dropped: any app or web page could call it.
- Sandbox exceptions cover the home folder and `/Volumes`. Local builds only, not App Store.
- Never overwrite: `untitled`, `untitled 2`, ...
- Office files come from blank templates, because a 0-byte file does not open.
- Menu and file name follow the system language: English or Portuguese (Brazil).
