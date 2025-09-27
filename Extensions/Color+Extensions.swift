import SwiftUI

extension Color {
    init?(hex: String) {
        var hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        hexSanitized = hexSanitized.replacingOccurrences(of: "#", with: "")

        guard hexSanitized.count == 6 else { return nil }

        var rgb: UInt64 = 0
        Scanner(string: hexSanitized).scanHexInt64(&rgb)

        let red = Double((rgb & 0xFF0000) >> 16) / 255.0
        let green = Double((rgb & 0x00FF00) >> 8) / 255.0
        let blue = Double(rgb & 0x0000FF) / 255.0

        self.init(red: red, green: green, blue: blue)
    }

    func toHex() -> String {
        guard let components = cgColor?.components, components.count >= 3 else {
            return "#000000"
        }

        let red = Int((components[0] * 255.0).rounded())
        let green = Int((components[1] * 255.0).rounded())
        let blue = Int((components[2] * 255.0).rounded())

        return String(format: "#%02X%02X%02X", red, green, blue)
    }

    // Preset colors for habit selection
    static let habitColors: [Color] = [
        Color(hex: "#FF6B6B")!, // Red
        Color(hex: "#4ECDC4")!, // Teal
        Color(hex: "#45B7D1")!, // Blue
        Color(hex: "#96CEB4")!, // Green
        Color(hex: "#FECA57")!, // Yellow
        Color(hex: "#FF9FF3")!, // Pink
        Color(hex: "#54A0FF")!, // Light Blue
        Color(hex: "#5F27CD")!, // Purple
    ]
}