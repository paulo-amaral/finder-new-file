<img src="docs/icon.png" width="128" alt="Finder New File icon">

# Finder New File: create a new file from the Mac right-click menu

[![Build](https://github.com/paulo-amaral/finder-new-file/actions/workflows/build.yml/badge.svg)](https://github.com/paulo-amaral/finder-new-file/actions/workflows/build.yml) [![Release](https://img.shields.io/github/v/release/paulo-amaral/finder-new-file)](https://github.com/paulo-amaral/finder-new-file/releases/latest) ![macOS 14+](https://img.shields.io/badge/macOS-14%2B-blue) [![MIT](https://img.shields.io/badge/license-MIT-green)](LICENSE)

[Português (Brasil)](README.pt-BR.md)

macOS has "New Folder" in the Finder right-click menu, but no "New File". This free, open source Finder extension adds it: create a text, Markdown, Word, Excel or PowerPoint file in any folder, without opening an app first.

<img src="docs/menu.png" width="420" alt="macOS Finder context menu with the New File submenu: Text, Markdown, Word, Excel, PowerPoint">

Right-click an empty area of a folder, choose **New File**, and pick Text (.txt), Markdown (.md), Word (.docx), Excel (.xlsx) or PowerPoint (.pptx). Existing files are never overwritten.

## Download

For Apple Silicon Macs with macOS 14 or later:

1. Get `FinderNewFile.zip` from the [latest release](https://github.com/paulo-amaral/finder-new-file/releases/latest), unzip it and move the app to `~/Applications` or `/Applications`.
2. Open it. The app is not notarized, so macOS blocks it the first time: go to System Settings, Privacy & Security, and choose Open Anyway.
3. Use the button in the app to open the extension settings and enable Finder New File.

## Build from source

Requires macOS 14 or later and Xcode. This also works on Intel Macs.

```bash
git clone https://github.com/paulo-amaral/finder-new-file.git
```

```bash
cd finder-new-file && ./build.sh
```

If the menu does not show, open `~/Applications/Finder New File.app` and follow the button to the extension settings.

## Limits

- Writes only inside your home folder and on volumes under `/Volumes`.
- Cloud folders (iCloud Drive, OneDrive, Google Drive) may not show the menu.
- The build is signed ad hoc, for your own Mac.

## Uninstall

```bash
pluginkit -e ignore -i io.github.paulo-amaral.findernewfile.extension && rm -rf "$HOME/Applications/Finder New File.app"
```

## Development

`./build.sh test` runs the tests. See [docs/design.md](docs/design.md).

## License

MIT
