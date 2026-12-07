import Foundation
import Postbox

/// AlfaGram: hidden chats were REMOVED from the iOS app (App Review, guideline 5.6).
/// The API stays only so existing call sites compile: nothing is ever hidden, nothing can be revealed,
/// and the list / code a previous version stored is wiped on first use.
public enum AlfaHiddenChats {
    private static let listKey = "alfa_hidden_chats"
    private static let codeKey = "alfa_hidden_chats_code"
    private static let numericKey = "alfa_hidden_chats_numeric"

    public static let revealRequestNotification = Notification.Name("AlfaHiddenChatsRevealRequest")
    public static let didChangeNotification = Notification.Name("AlfaHiddenChatsDidChange")

    private static let purgeLegacy: Void = {
        AlfaSharedDefaults.value.removeObject(forKey: listKey)
        AlfaSharedDefaults.value.removeObject(forKey: codeKey)
        AlfaSharedDefaults.value.removeObject(forKey: numericKey)
    }()

    public static var isEnabled: Bool {
        _ = purgeLegacy
        return false
    }

    public static var isNumericCode: Bool {
        return true
    }

    public static func setCode(_ code: String, numeric: Bool) {
        _ = purgeLegacy
    }

    public static func checkCode(_ code: String) -> Bool {
        return false
    }

    public static func disable() {
        _ = purgeLegacy
    }

    public static var isRevealed: Bool {
        return false
    }

    public static func setRevealed(_ value: Bool) {
    }

    public static func isHidden(accountPeerId: PeerId, peerId: PeerId) -> Bool {
        _ = purgeLegacy
        return false
    }

    public static func isHiddenNow(accountPeerId: PeerId, peerId: PeerId) -> Bool {
        return false
    }

    public static func setHidden(accountPeerId: PeerId, peerId: PeerId, hidden: Bool) {
    }
}
