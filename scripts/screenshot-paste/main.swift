// Rend les captures du presse-papiers collables dans le Finder :
// une image « nue » reçoit en plus un file URL vers un PNG en cache.
import AppKit

let pasteboard = NSPasteboard.general
let fm = FileManager.default
let cache = fm.urls(for: .cachesDirectory, in: .userDomainMask)[0]
    .appendingPathComponent("screenshot-paste", isDirectory: true)

// Une image copiée depuis une app (navigateur, Finder…) porte d'autres types :
// on n'y touche pas.
let bareImageTypes: Set<String> = [
    "public.png", "public.tiff", "Apple PNG pasteboard type", "NeXT TIFF v4.0 pasteboard type",
]

let formatter = DateFormatter()
formatter.locale = Locale(identifier: "fr_FR")
formatter.dateFormat = "yyyy-MM-dd 'à' HH.mm.ss"

func prune() {
    let limit = Date().addingTimeInterval(-7 * 24 * 3600)
    for file in (try? fm.contentsOfDirectory(at: cache, includingPropertiesForKeys: [.contentModificationDateKey])) ?? [] {
        if let date = try? file.resourceValues(forKeys: [.contentModificationDateKey]).contentModificationDate, date < limit {
            try? fm.removeItem(at: file)
        }
    }
}

func handleChange() {
    guard let items = pasteboard.pasteboardItems, items.count == 1 else { return }
    let types = items[0].types.map(\.rawValue)
    guard !types.isEmpty, types.allSatisfy(bareImageTypes.contains) else { return }

    let png = items[0].data(forType: .png)
        ?? items[0].data(forType: .tiff).flatMap { NSBitmapImageRep(data: $0)?.representation(using: .png, properties: [:]) }
    guard let png else { return }

    let file = cache.appendingPathComponent("Capture d’écran \(formatter.string(from: Date())).png")
    do {
        try fm.createDirectory(at: cache, withIntermediateDirectories: true, attributes: [.posixPermissions: 0o700])
        try png.write(to: file, options: .atomic)
    } catch {
        NSLog("screenshot-paste: %@", error.localizedDescription)
        return
    }

    let item = NSPasteboardItem()
    item.setData(png, forType: .png)
    item.setString(file.absoluteString, forType: .fileURL)
    pasteboard.clearContents()
    pasteboard.writeObjects([item])
    prune()
}

var lastChange = pasteboard.changeCount
Timer.scheduledTimer(withTimeInterval: 0.3, repeats: true) { _ in
    autoreleasepool {
        guard pasteboard.changeCount != lastChange else { return }
        handleChange()
        lastChange = pasteboard.changeCount
    }
}
RunLoop.main.run()
