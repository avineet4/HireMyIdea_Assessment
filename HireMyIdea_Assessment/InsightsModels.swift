import Foundation
import CoreGraphics

struct HeroBar: Identifiable, Hashable, Sendable {
    let id = UUID()
    let height: CGFloat
    let colorHex: String
    let opacity: Double
}

struct CycleDayEntry: Identifiable, Hashable, Sendable {
    let id = UUID()
    let value: Int
}

struct CycleTrendPage: Sendable {
    let months: [String]
    let values: [Int]
}

struct BodySignalLevel: Identifiable, Hashable, Sendable {
    let id = UUID()
    let value: Int
}

struct SymptomRow: Identifiable, Hashable, Sendable {
    let id = UUID()
    let percentText: String
    let name: String
    let colorHex: String
}

/// Precomputed donut layout for the symptom chart (view reads these; geometry lives off SwiftUI).
struct SymptomDonutSegmentLayout: Identifiable, Sendable, Hashable {
    let id: UUID
    let trimStart: CGFloat
    let trimEnd: CGFloat
    let labelAngleRadians: CGFloat
    let percentText: String
    let name: String
    let colorHex: String
}

struct LifestyleImpactRow: Identifiable, Hashable, Sendable {
    let id = UUID()
    let title: String
    let progress: CGFloat
    let colorHex: String
}

struct BottomTab: Identifiable, Hashable, Sendable {
    let id = UUID()
    let iconName: String
    let title: String
    let isSelected: Bool
}
