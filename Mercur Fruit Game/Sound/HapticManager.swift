import UIKit

enum HapticManager {

    private static var isVibrationEnabled: Bool {
        UserDefaults.standard.object(forKey: "isVibrationEnabled") as? Bool ?? true
    }

    static func wrongFeedback() {
        guard isVibrationEnabled else { return }
        let generator = UINotificationFeedbackGenerator()
        generator.prepare()
        generator.notificationOccurred(.error)
    }

    static func correctFeedback() {
        guard isVibrationEnabled else { return }
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.prepare()
        generator.impactOccurred()
    }
}
