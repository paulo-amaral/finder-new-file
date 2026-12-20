import Foundation

/// Writes `contents` to "name.ext", "name 2.ext", ... and never overwrites an existing file.
func createFile(in folder: URL, baseName: String, ext: String, contents: Data) throws -> URL {
    var number = 1
    while true {
        let name = number == 1 ? baseName : "\(baseName) \(number)"
        let url = folder.appendingPathComponent("\(name).\(ext)")
        do {
            try contents.write(to: url, options: .withoutOverwriting)
            return url
        } catch CocoaError.fileWriteFileExists {
            number += 1
        }
    }
}
