import SwiftUI

struct HeroCardView: View {
    let viewModel: InsightsViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(viewModel.stabilitySummaryTitle)
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(Color.primary)
                .padding(.horizontal, 4)

            VStack(alignment: .leading, spacing: 24) {
                Text(viewModel.heroDescription)
                    .font(.system(size: 14, weight: .regular))
                    .foregroundStyle(Color.secondary)

                VStack(alignment: .leading, spacing: 4) {
                    Text(viewModel.heroScoreTitle)
                        .font(.system(size: 16, weight: .regular))
                        .foregroundStyle(Color.primary)
                    Text(viewModel.heroScoreValue)
                        .font(.system(size: 26, weight: .bold))
                        .foregroundStyle(Color.primary)
                }

                VStack(spacing: 8) {
                    HStack(spacing: 8) {
                        // Y-Axis
                        VStack {
                            ForEach(Array(viewModel.heroCycleDurationAxisLabels.enumerated()), id: \.offset) { index, label in
                                Text(label)
                                if index < viewModel.heroCycleDurationAxisLabels.count - 1 {
                                    Spacer()
                                }
                            }
                        }
                        .font(.system(size: 11, weight: .regular))
                        .foregroundStyle(Color.primary)
                        .frame(height: 100)
                        
                        // Graph Area
                        GeometryReader { proxy in
                            ZStack {
                                // Background Wave (Light)
                                WaveShape(isBackground: true)
                                    .fill(Color(hex: "#E6E0FB"))
                                
                                // Foreground Wave (Darker)
                                WaveShape(isBackground: false)
                                    .fill(Color(hex: "#B4A8DA"))

                                let marX = proxy.size.width * viewModel.heroChartHighlightXFraction
                                
                                Path { path in
                                    path.move(to: CGPoint(x: marX, y: proxy.size.height))
                                    path.addLine(to: CGPoint(x: marX, y: 35))
                                }
                                .stroke(style: StrokeStyle(lineWidth: 1.5, dash: [4, 4]))
                                .foregroundStyle(Color(hex: "#6E8C82"))
                                
                                Circle()
                                    .fill(Color(hex: "#6E8C82"))
                                    .frame(width: 10, height: 10)
                                    .position(x: marX, y: 35)
                                
                                TooltipView(text: viewModel.heroStatus)
                                    .position(x: marX, y: -5)
                            }
                        }
                        .frame(height: 100)
                    }
                    
                    // X-Axis
                    HStack {
                        Spacer().frame(width: 25) // Offset for Y-Axis
                        HStack {
                            ForEach(viewModel.heroMonths, id: \.self) { month in
                                Text(month)
                                    .font(.system(size: 12, weight: month == viewModel.highlightedHeroMonth ? .medium : .regular))
                                    .foregroundStyle(month == viewModel.highlightedHeroMonth ? Color.primary : Color.secondary)
                                    .frame(maxWidth: .infinity)
                            }
                        }
                    }
                }
            }
            .padding(16)
            .frame(width: 373, height: 305)
            .background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
            .shadow(color: .black.opacity(0.04), radius: 10, x: 0, y: 4)
        }
    }
}

struct WaveShape: Shape {
    var isBackground: Bool
    
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let w = rect.width
        let h = rect.height
        
        path.move(to: CGPoint(x: 0, y: h))
        
        if isBackground {
            // Lighter purple curve that goes higher
            path.addCurve(to: CGPoint(x: w, y: h * 0.22),
                          control1: CGPoint(x: w * 0.4, y: h * 0.90),
                          control2: CGPoint(x: w * 0.8, y: h * 0.48))

            path.addLine(to: CGPoint(x: w, y: h))
        } else {
            // Darker purple curve that goes lower
            path.addCurve(to: CGPoint(x: w, y: h * 0.57),
                          control1: CGPoint(x: w * 0.5, y: h * 0.90),
                          control2: CGPoint(x: w * 0.8, y: h * 0.67))
            // Start the return curve slightly lower on Y.
            path.addLine(to: CGPoint(x: w, y: h * 0.8))
            // Return to the start with a straight lower edge.
            path.addLine(to: CGPoint(x: 0, y: h))
        }
        
        path.closeSubpath()
        return path
    }
}

struct TooltipView: View {
    var text: String
    var body: some View {
        VStack(spacing: 0) {
            Text(text)
                .font(.system(size: 11, weight: .regular))
                .multilineTextAlignment(.center)
                .foregroundStyle(Color(UIColor.systemBackground))
                .padding(.horizontal, 10)
                .padding(.vertical, 8)
                .background(Color.primary)
                .clipShape(RoundedRectangle(cornerRadius: 8))
            
            // Triangle pointer
            Path { path in
                path.move(to: CGPoint(x: 0, y: 0))
                path.addLine(to: CGPoint(x: 12, y: 0))
                path.addLine(to: CGPoint(x: 6, y: 6))
                path.closeSubpath()
            }
            .fill(Color.primary)
            .frame(width: 12, height: 6)
        }
    }
}

#Preview {
    ContentView()
}
