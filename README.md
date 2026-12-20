# Finder New File

[Português (Brasil)](README.pt-BR.md)

macOS has "New Folder" in the Finder right-click menu, but no "New File". This Finder extension adds it.

Right-click an empty area of a folder, choose **New File**, and pick Text (.txt), Markdown (.md), Word (.docx), Excel (.xlsx) or PowerPoint (.pptx). Existing files are never overwritten.

## Install

Requires macOS 14 or later and Xcode.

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
