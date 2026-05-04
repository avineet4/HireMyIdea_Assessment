import CoreGraphics
import Foundation

/// UI-free layout helpers used by `InsightsViewModel` (MVVM: domain/geometry separate from SwiftUI views).
enum InsightsChartGeometry {
    static func symptomDonutSegments(rows: [SymptomRow]) -> [SymptomDonutSegmentLayout] {
        let percentages = rows.map { parsePercentage($0.percentText) }
        let total = percentages.reduce(0, +)
        guard total > 0 else { return [] }

        var currentStart: CGFloat = 0
        var layouts: [SymptomDonutSegmentLayout] = []
        layouts.reserveCapacity(rows.count)

        for (index, row) in rows.enumerated() {
            let fraction = percentages[index] / total
            let start = currentStart
            let end = currentStart + fraction
            let mid = (start + end) / 2
            let radians = (mid * 360 - 90) * .pi / 180

            layouts.append(
                SymptomDonutSegmentLayout(
                    id: row.id,
                    trimStart: start,
                    trimEnd: end,
                    labelAngleRadians: radians,
                    percentText: row.percentText,
                    name: row.name,
                    colorHex: row.colorHex
                )
            )
            currentStart = end
        }
        return layouts
    }

    private static func parsePercentage(_ text: String) -> CGFloat {
        let numericString = text.replacingOccurrences(of: "%", with: "")
        guard let val = Double(numericString) else { return 0 }
        return CGFloat(val)
    }
}
