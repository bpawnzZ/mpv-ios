import Foundation

extension Notification.Name {
    static let mpvOpenURL = Notification.Name("mpvOpenURL")
}

/// Maps an incoming URL (mpv://…?url=<something>, or a document URL) to the media URL to play.
enum OpenURLSupport {
    static func mediaURL(from incoming: URL) -> URL? {
        if incoming.isFileURL { return incoming }
        let items = URLComponents(url: incoming, resolvingAgainstBaseURL: false)?.queryItems ?? []
        let raw = items.first(where: { $0.name == "url" })?.value ?? items.first?.value ?? ""
        if raw.isEmpty { return nil }
        if raw.hasPrefix("/") { return URL(fileURLWithPath: raw) }
        return URL(string: raw)
    }
}
