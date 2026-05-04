import SwiftUI

struct BodyMetabolicCardView: View {
    @Bindable var viewModel: InsightsViewModel

    private var weightValues: [CGFloat] {
        viewModel.weightValues.map { CGFloat($0) }
    }

    private var xAxisLabels: [String] {
        viewModel.bodySignalXAxisLabels
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text(viewModel.bodyMetabolicTitle)
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(Color.primary)
                .padding(.leading, 4)

            VStack(spacing: 24) {
                // Header
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(viewModel.weightTitle)
                            .font(.system(size: 18))
                            .foregroundStyle(Color.primary)
                        Text(viewModel.weightSubtitle)
                            .font(.system(size: 14, weight: .regular))
                            .foregroundStyle(Color.secondary)
                    }
                    Spacer()
                    HStack(spacing: 4) {
                        ForEach(InsightsViewModel.WeightRange.allCases, id: \.self) { range in
                            let isSelected = viewModel.selectedWeightRange == range
                            Button {
                                withAnimation(.spring(response: 0.28, dampingFraction: 0.9)) {
                                    viewModel.selectedWeightRange = range
                                }
                            } label: {
                                Text(range.rawValue)
                                    .font(.system(size: 13, weight: .medium))
                                    .foregroundStyle(isSelected ? AnyShapeStyle(Color.white) : AnyShapeStyle(.tertiary))
                                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                                    .background(
                                        RoundedRectangle(cornerRadius: 11, style: .continuous)
                                            .fill(
                                                isSelected ? AnyShapeStyle(Color.black) : AnyShapeStyle(Color(.systemGray6))
                                            )
                                    )
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(2)
                    .frame(width: 144, height: 36)
                }
                
                // Chart Area
                VStack(spacing: 12) {
                    HStack(spacing: 16) {
                        // Y-Axis
                        VStack {
                            Text("75")
                            Spacer()
                            Text("50")
                            Spacer()
                            Text("25")
                        }
                        .font(.system(size: 11, weight: .regular))
                        .foregroundStyle(Color.primary)
                        .frame(height: 140)
                        
                        GeometryReader { proxy in
                            ZStack {
                                // Horizontal Grid Lines
                                VStack(spacing: 0) {
                                    DashedLine().stroke(style: StrokeStyle(lineWidth: 1, dash: [4, 4]))
                                        .foregroundStyle(Color.secondary.opacity(0.2)).frame(height: 1)
                                    Spacer()
                                    DashedLine().stroke(style: StrokeStyle(lineWidth: 1, dash: [4, 4]))
                                        .foregroundStyle(Color.secondary.opacity(0.2)).frame(height: 1)
                                    Spacer()
                                    DashedLine().stroke(style: StrokeStyle(lineWidth: 1, dash: [4, 4]))
                                        .foregroundStyle(Color.secondary.opacity(0.2)).frame(height: 1)
                                }
                                
                                Group {
                                    // Spline Chart Area & Line
                                    WeightSplineShape(values: weightValues)
                                        .fill(
                                            LinearGradient(
                                                colors: [Color.pink.opacity(0.3), Color.pink.opacity(0.0)],
                                                startPoint: .top,
                                                endPoint: .bottom
                                            )
                                        )
                                    
                                    WeightSplineShape(values: weightValues, isLine: true)
                                        .stroke(
                                            LinearGradient(
                                                colors: [Color.pink.opacity(0.8), Color.pink.opacity(0.4)],
                                                startPoint: .leading,
                                                endPoint: .trailing
                                            ),
                                            lineWidth: 2
                                        )
                                    
                                    // Data Points
                                    let step = proxy.size.width / CGFloat(max(weightValues.count, 1))
                                    ForEach(Array(weightValues.enumerated()), id: \.offset) { index, value in
                                        let x = (CGFloat(index) + 0.5) * step
                                        let normalizedY = 1.0 - ((value - 25) / 50)
                                        let y = normalizedY * proxy.size.height
                                        
                                        Circle()
                                            .fill(Color(UIColor.systemBackground))
                                            .frame(width: 8, height: 8)
                                            .background(
                                                Circle().stroke(
                                                    LinearGradient(
                                                        colors: [Color.pink.opacity(0.7), Color.pink.opacity(0.3)],
                                                        startPoint: .topLeading,
                                                        endPoint: .bottomTrailing
                                                    ),
                                                    lineWidth: 2
                                                )
                                            )
                                            .position(x: x, y: y)
                                    }
                                }
                                .id(viewModel.selectedWeightRange)
                                .transition(.opacity.combined(with: .scale(scale: 0.98)))
                                .animation(.easeInOut(duration: 0.28), value: viewModel.selectedWeightRange)
                            }
                        }
                        .frame(height: 140)
                    }
                    
                    // X-Axis
                    HStack {
                        Spacer().frame(width: 30) // Y-axis offset
                        HStack {
                            ForEach(xAxisLabels, id: \.self) { label in
                                Text(label)
                                    .font(.system(size: 11, weight: .regular))
                                    .foregroundStyle(Color.primary)
                                    .frame(maxWidth: .infinity)
                            }
                        }
                        .id(viewModel.selectedWeightRange)
                        .transition(.opacity)
                        .animation(.easeInOut(duration: 0.22), value: viewModel.selectedWeightRange)
                    }
                }
            }
            .padding(20)
            .frame(width: 373, height: 266)
            .background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
            .shadow(color: .black.opacity(0.04), radius: 10, x: 0, y: 4)
        }
    }
}

struct WeightSplineShape: Shape {
    var values: [CGFloat]
    var isLine: Bool = false
    
    func path(in rect: CGRect) -> Path {
        var path = Path()
        guard values.count > 1 else { return path }
        
        let step = rect.width / CGFloat(values.count)
        var corePoints: [CGPoint] = []
        
        for (index, value) in values.enumerated() {
            let x = (CGFloat(index) + 0.5) * step
            let normalizedY = 1.0 - ((value - 25) / 50)
            let y = normalizedY * rect.height
            corePoints.append(CGPoint(x: x, y: y))
        }
        
        // Extend the curve to the chart's horizontal edges.
        let points: [CGPoint] =
            [CGPoint(x: 0, y: corePoints.first?.y ?? 0)]
            + corePoints
            + [CGPoint(x: rect.width, y: corePoints.last?.y ?? rect.height)]

        path.move(to: points[0])
        
        for i in 1..<points.count {
            let previous = points[i - 1]
            let current = points[i]
            
            let controlPoint1 = CGPoint(x: (previous.x + current.x) / 2, y: previous.y)
            let controlPoint2 = CGPoint(x: (previous.x + current.x) / 2, y: current.y)
            
            path.addCurve(to: current, control1: controlPoint1, control2: controlPoint2)
        }
        
        if !isLine {
            path.addLine(to: CGPoint(x: rect.width, y: rect.height))
            path.addLine(to: CGPoint(x: 0, y: rect.height))
            path.closeSubpath()
        }
        
        return path
    }
}

#Preview {
    ContentView()
}
