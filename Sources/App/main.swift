import Cocoa
import FinderSync

let app = NSApplication.shared
app.setActivationPolicy(.regular)
app.activate()

let enabled = FIFinderSyncController.isExtensionEnabled
let alert = NSAlert()
alert.messageText = NSLocalizedString(enabled ? "New File is ready" : "Turn on the Finder extension", comment: "")
alert.informativeText = NSLocalizedString(
    enabled ? "Right-click an empty area of a folder and choose New File."
            : "Enable Finder New File in the extension settings, then right-click an empty area of a folder.",
    comment: "")
alert.addButton(withTitle: NSLocalizedString("OK", comment: ""))
alert.addButton(withTitle: NSLocalizedString("Open Extension Settings…", comment: ""))
if alert.runModal() == .alertSecondButtonReturn {
    FIFinderSyncController.showExtensionManagementInterface()
}
