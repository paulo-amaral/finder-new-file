import Cocoa
import FinderSync

@objc(FinderSync)
final class FinderSync: FIFinderSync {
    private static let types: [(title: String, ext: String)] = [
        ("Text", "txt"), ("Markdown", "md"), ("Word", "docx"), ("Excel", "xlsx"), ("PowerPoint", "pptx"),
    ]

    override init() {
        super.init()
        FIFinderSyncController.default().directoryURLs = [URL(fileURLWithPath: "/")]
    }

    override func menu(for menuKind: FIMenuKind) -> NSMenu? {
        guard menuKind == .contextualMenuForContainer else { return nil }
        let submenu = NSMenu()
        for (tag, type) in Self.types.enumerated() {
            let item = NSMenuItem(title: "\(NSLocalizedString(type.title, comment: "")) (.\(type.ext))",
                                  action: #selector(newFile(_:)), keyEquivalent: "")
            item.tag = tag // Finder copies the item; only title, action and tag survive
            submenu.addItem(item)
        }
        let menu = NSMenu()
        let root = NSMenuItem(title: NSLocalizedString("New File", comment: ""), action: nil, keyEquivalent: "")
        // A colored icon: Finder draws template symbols black, even on a dark menu.
        root.image = Bundle.main.image(forResource: "AppIcon")
        root.image?.size = NSSize(width: 16, height: 16)
        root.submenu = submenu
        menu.addItem(root)
        return menu
    }

    @objc private func newFile(_ sender: NSMenuItem) {
        guard let folder = FIFinderSyncController.default().targetedURL() else { return }
        let ext = Self.types[sender.tag].ext
        do {
            let template = Bundle.main.url(forResource: "blank", withExtension: ext)
            let url = try createFile(in: folder, baseName: NSLocalizedString("untitled", comment: ""),
                                     ext: ext, contents: template.map { try Data(contentsOf: $0) } ?? Data())
            NSWorkspace.shared.activateFileViewerSelecting([url])
        } catch {
            NSLog("Finder New File: %@", error.localizedDescription)
            NSSound.beep()
        }
    }
}
