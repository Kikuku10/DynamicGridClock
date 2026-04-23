//
//  SaverShared.swift
//  DynamicGridClock
//
//  Created by Mimi on 4/12/26.
//

import SwiftUI

// --- 公共工具 1：HEX 转换 ---
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let (r, g, b): (Double, Double, Double) = {
            let red = Double((int >> 16) & 0xFF) / 255.0
            let green = Double((int >> 8) & 0xFF) / 255.0
            let blue = Double(int & 0xFF) / 255.0
            return (red, green, blue)
        }()
        self.init(.sRGB, red: r, green: g, blue: b, opacity: 1)
    }

    func toHex() -> String? {
        let nsc = NSColor(self)
        guard let rgbColor = nsc.usingColorSpace(.sRGB) else { return nil }
        let red = Int(round(rgbColor.redComponent * 255))
        let green = Int(round(rgbColor.greenComponent * 255))
        let blue = Int(round(rgbColor.blueComponent * 255))
        return String(format: "#%02X%02X%02X", red, green, blue)
    }
}

// --- 公共工具 2：主题枚举 ---
enum SaverTheme: String, CaseIterable {
    case cyan = "#00FFFF"
    case amber = "#FFB000"
    case matrix = "#00FF41"
    case crimson = "#FF0055"
    case ghost = "#A0A0A0"
    case custom = "CUSTOM"
    
    var color: Color {
        if self == .custom {
            // 这里可以返回一个默认色，实际颜色由 ClockGridView 里的 AppStorage 决定
            return Color.white
        }
        return Color(hex: self.rawValue)
    }
    
    var displayName: String {
        switch self {
        case .cyan: return "cyan"
        case .amber: return "amber"
        case .matrix: return "matrix"
        case .crimson: return "crimson"
        case .ghost: return "ghost"
        case .custom: return "custom"
        }
    }
}
