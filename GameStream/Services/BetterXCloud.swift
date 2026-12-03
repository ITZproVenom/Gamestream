import Foundation
import CryptoKit

private func betterXCloudSHA256(_ data: Data) -> String {
    SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined()
}

/// Downloads and caches the Better xCloud userscript.
///
/// The script is only ever installed as a `WKUserScript` at document start.
/// 1.x also re-ran the whole script with `evaluateJavaScript` after every
/// navigation, so the page ended up with the script applied twice and two sets
/// of event handlers and menus.
actor BetterXCloud {
    static let shared = BetterXCloud()

    /// This is deliberately pinned: the userscript executes inside the signed-in
    /// Xbox origin. Update the version and both digests only after reviewing a
    /// new upstream release; changing the pin requires a GameStream app release.
    private static let pinnedVersion = "6.7.13"
    private static let pinnedScriptSHA256 = "2293b470bae29cd099162e5a28d77fbd532bf75bea9930e7eb5417ff5714db94"
    private static let sourceURL = URL(
        string: "https://github.com/redphx/better-xcloud/releases/download/v6.7.13/better-xcloud.user.js"
    )!
    private static let scriptKey = "betterXCloud.script"
    private static let fetchedKey = "betterXCloud.fetchedAt"
    private static let versionKey = "betterXCloud.version"
    private static let maxAge: TimeInterval = 86_400

    /// Everything Better xCloud keeps in the page's localStorage. A reinstall
    /// that leaves these behind is not a reinstall: its cached patch bundle
    /// and its settings outlive the script that wrote them, and a stale patch
    /// cache against a newer page is exactly how its buttons stop responding.
    static let storageKeys = [
        "BetterXcloud",
        "BetterXcloud.Stream",
        "BetterXcloud.Locale",
        "BetterXcloud.Locale.Translations",
        "BetterXcloud.UserAgent",
        "BetterXcloud.Patches.Cache",
        "BetterXcloud.Patches.Cache.Signature",
        "BetterXcloud.GhPages.CommitHash",
        "BetterXcloud.GhPages.CustomTouchLayouts",
        "BetterXcloud.GhPages.ForceNativeMkb",
        "BetterXcloud.GhPages.LocalCoOp"
    ]

    /// Clears that storage inside the page, including any key the script adds
    /// later that keeps to its own prefix.
    static let purgeJS: String = {
        let list = storageKeys.map { "\"\($0)\"" }.joined(separator: ", ")
        return """
        (function() {
            var removed = [];
            try {
                var known = [\(list)];
                for (var i = 0; i < known.length; i++) {
                    if (localStorage.getItem(known[i]) !== null) {
                        localStorage.removeItem(known[i]);
                        removed.push(known[i]);
                    }
                }
                for (var j = localStorage.length - 1; j >= 0; j--) {
                    var key = localStorage.key(j);
                    if (key && key.indexOf("BetterXcloud") === 0) {
                        localStorage.removeItem(key);
                        removed.push(key);
                    }
                }
            } catch (e) {}
            return removed.join(", ");
        })();
        """
    }()

    /// Read synchronously when building a webview configuration, which happens
    /// on the main actor and cannot await.
    nonisolated var cachedScript: String? {
        guard UserDefaults.standard.string(forKey: Self.versionKey) == Self.pinnedVersion,
              let value = UserDefaults.standard.string(forKey: Self.scriptKey),
              betterXCloudSHA256(Data(value.utf8)) == Self.pinnedScriptSHA256 else { return nil }
        return value
    }

    nonisolated var lastFetched: Date? {
        UserDefaults.standard.object(forKey: Self.fetchedKey) as? Date
    }

    /// The `@version` from the userscript header, so Settings can name the
    /// build rather than only the day it was downloaded.
    nonisolated var version: String? {
        UserDefaults.standard.string(forKey: Self.versionKey)
    }

    private var refreshTask: Task<Bool, Never>?

    /// Fetch the script if it is missing or a day old.
    func refreshIfNeeded() async {
        let age = Date().timeIntervalSince(lastFetched ?? .distantPast)
        guard cachedScript == nil || age > Self.maxAge else { return }
        await refresh()
    }

    @discardableResult
    func refresh() async -> Bool {
        if let refreshTask { return await refreshTask.value }
        let task = Task { await download() }
        refreshTask = task
        let result = await task.value
        refreshTask = nil
        return result
    }

    private func download() async -> Bool {

        var request = URLRequest(url: Self.sourceURL)
        request.timeoutInterval = 20
        request.cachePolicy = .reloadIgnoringLocalCacheData

        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            guard let http = response as? HTTPURLResponse,
                  (200...299).contains(http.statusCode) else {
                await log(.warn, "unexpected response fetching Better xCloud")
                return false
            }
            guard betterXCloudSHA256(data) == Self.pinnedScriptSHA256 else {
                await log(.warn, "Better xCloud checksum did not match the pinned release")
                return false
            }
            guard let raw = String(data: data, encoding: .utf8), raw.count > 1000,
                  Self.parseVersion(raw) == Self.pinnedVersion else {
                await log(.warn, "Better xCloud pinned release was not valid UTF-8 or had an unexpected version")
                return false
            }

            let version = Self.pinnedVersion
            UserDefaults.standard.set(raw, forKey: Self.scriptKey)
            UserDefaults.standard.set(Date(), forKey: Self.fetchedKey)
            UserDefaults.standard.set(version, forKey: Self.versionKey)
            await log(.info, "Better xCloud \(version) installed "
                      + "(\(raw.count) characters; pinned digest verified)")
            return true
        } catch {
            await log(.warn, "could not fetch Better xCloud: \(error.localizedDescription)")
            return false
        }
    }

    func clear() {
        UserDefaults.standard.removeObject(forKey: Self.scriptKey)
        UserDefaults.standard.removeObject(forKey: Self.fetchedKey)
        UserDefaults.standard.removeObject(forKey: Self.versionKey)
    }

    /// A genuine reinstall: throw away the cached script, throw away what the
    /// script stored in the page, download it again, and let the next stream
    /// start from nothing. Refreshing alone left the old patch cache in place.
    @discardableResult
    func reinstall() async -> Bool {
        await log(.info, "reinstalling Better xCloud")
        await MainActor.run {
            XboxWebView.Registry.shared.purgeBetterXCloudStorage()
            XboxWebView.Registry.shared.release()
        }
        if let refreshTask { _ = await refreshTask.value }
        clear()
        let ok = await refresh()
        if !ok { await log(.warn, "reinstall could not download the script") }
        return ok
    }

    private static func parseVersion(_ source: String) -> String? {
        for line in source.components(separatedBy: "\n").prefix(40) {
            guard line.contains("@version") else { continue }
            let parts = line.split(separator: " ").filter { !$0.isEmpty }
            if let value = parts.last, value != "@version" { return String(value) }
        }
        return nil
    }

    private func log(_ level: AppLog.Level, _ message: String) async {
        await MainActor.run { AppLog.shared.record(level, "betterxcloud", message) }
    }
}
