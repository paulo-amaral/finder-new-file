import Foundation

let dir = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
defer { try? FileManager.default.removeItem(at: dir) }

let first = try createFile(in: dir, baseName: "untitled", ext: "txt", contents: Data("a".utf8))
let second = try createFile(in: dir, baseName: "untitled", ext: "txt", contents: Data())
precondition(first.lastPathComponent == "untitled.txt")
precondition(second.lastPathComponent == "untitled 2.txt")
precondition(try! Data(contentsOf: first) == Data("a".utf8), "existing file was overwritten")

do {
    _ = try createFile(in: dir.appendingPathComponent("missing"), baseName: "x", ext: "txt", contents: Data())
    preconditionFailure("expected an error for a missing folder")
} catch {}
print("ok")
