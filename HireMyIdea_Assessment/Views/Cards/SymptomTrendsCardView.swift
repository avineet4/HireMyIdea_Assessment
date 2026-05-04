import SwiftUI

struct SymptomTrendsCardView: View {
    let viewModel: InsightsViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text(viewModel.symptomTrendsTitle)
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(Color.primary)
                .padding(.leading, 4)

            VStack(alignment: .leading, spacing: 24) {
                VStack(alignment: .leading, spacing: 7) {
                    Text("Symptom Trends")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(Color.primary)

                    Text(viewModel.symptomComparisonSubtitle)
                        .font(.system(size: 14, weight: .regular))
                        .foregroundStyle(Color.secondary)
                }

                // Donut Chart
                GeometryReader { proxy in
                    let size = min(proxy.size.width, proxy.size.height)
                    let center = CGPoint(x: proxy.size.width / 2, y: size / 2)
                    let radius = size / 2 - 25
                    let lineWidth: CGFloat = 45

                    ZStack {
                        // Drawing Arcs
                        ForEach(Array(viewModel.symptomRows.enumerated()), id: \.element.id) { index, row in
                            let (start, end) = segmentAngles(for: index)
                            
                            Circle()
                                .trim(from: start, to: end)
                                .stroke(style: StrokeStyle(lineWidth: lineWidth, lineCap: .butt))
                                .foregroundStyle(segmentStrokeGradient(colorHex: row.colorHex, start: start, end: end))
                                .frame(width: radius * 2, height: radius * 2)
                                .position(x: center.x, y: center.y)
                                // start drawing from top (angle -90)
                                .rotationEffect(.degrees(-90), anchor: .center)
                        }
                        
                        // Drawing Floating Labels
                        ForEach(Array(viewModel.symptomRows.enumerated()), id: \.element.id) { index, row in
                            let (start, end) = segmentAngles(for: index)
                            let midAngle = (start + end) / 2
                            // Convert midAngle to radians, offset by -90 degrees (-pi/2)
                            let radians = (midAngle * 360 - 90) * .pi / 180
                            
                            // Position the label to start from the middle of the ring and end outside
                            let labelRadius = radius + (lineWidth / 2)
                            let xOffset = CGFloat(cos(radians)) * labelRadius
                            let yOffset = CGFloat(sin(radians)) * labelRadius
                            
                            VStack(spacing: 2) {
                                Text(row.percentText)
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundStyle(Color.primary)
                                Text(row.name)
                                    .font(.system(size: 11, weight: .regular))
                                    .foregroundStyle(Color.primary)
                            }
                            .frame(width: 60, height: 60)
                            .background(Color(UIColor.systemBackground))
                            .clipShape(Circle())
                            .shadow(color: Color.black.opacity(0.08), radius: 6, x: 0, y: 3)
                            .position(x: center.x + xOffset, y: center.y + yOffset)
                        }
                    }
                }
                .frame(height: 260)
                .frame(maxWidth: .infinity)
            }
            .padding(20)
            .padding(.top, -5)
            .frame(width: 373, height: 376)
            .background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
            .shadow(color: .black.opacity(0.04), radius: 10, x: 0, y: 4)
        }
    }
    
    // Calculates the normalized start and end (0.0 to 1.0) for the trim based on the percentage
    private func segmentAngles(for index: Int) -> (CGFloat, CGFloat) {
        let percentages = viewModel.symptomRows.map { parsePercentage($0.percentText) }
        let total = percentages.reduce(0, +)
        
        var currentStart: CGFloat = 0
        for i in 0..<index {
            currentStart += percentages[i] / total
        }
        
        let end = currentStart + (percentages[index] / total)
        return (currentStart, end)
    }
    
    private func parsePercentage(_ text: String) -> CGFloat {
        let numericString = text.replacingOccurrences(of: "%", with: "")
        if let val = Double(numericString) {
            return CGFloat(val)
        }
        return 0
    }

    private func segmentStrokeGradient(colorHex: String, start: CGFloat, end: CGFloat) -> AngularGradient {
        let base = Color(hex: colorHex)
        return AngularGradient(
            gradient: Gradient(colors: [base, base.opacity(0.1)]),
            center: .center,
            startAngle: .degrees(Double(start) * 360),
            endAngle: .degrees(Double(end) * 360)
        )
    }
}

#Preview {
    ContentView()
}
