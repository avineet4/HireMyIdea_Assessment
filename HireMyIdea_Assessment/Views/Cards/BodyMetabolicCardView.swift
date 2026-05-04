import SwiftUI

struct BodyMetabolicCardView: View {
    @Bindable var viewModel: InsightsViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text(viewModel.bodyMetabolicTitle)
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(Color.primary)
                .padding(.leading, 4)

            VStack(spacing: 24) {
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
                                    viewModel.selectWeightRange(range)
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
                
                VStack(spacing: 12) {
                    HStack(spacing: 16) {
                        VStack {
                            ForEach(Array(viewModel.weightChartYAxisLabels.enumerated()), id: \.offset) { index, label in
                                Text(label)
                                if index < viewModel.weightChartYAxisLabels.count - 1 {
                                    Spacer()
                                }
                            }
                        }
                        .font(.system(size: 11, weight: .regular))
                        .foregroundStyle(Color.primary)
                        .frame(height: 140)
                        
                        GeometryReader { proxy in
                            ZStack {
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
                                    WeightSplineShape(
                                        values: viewModel.weightChartDisplayValues,
                                        valueFloor: viewModel.weightChartValueFloor,
                                        valueSpan: viewModel.weightChartValueSpan
                                    )
                                        .fill(
                                            LinearGradient(
                                                colors: [Color.pink.opacity(0.3), Color.pink.opacity(0.0)],
                                                startPoint: .top,
                                                endPoint: .bottom
                                            )
                                        )
                                    
                                    WeightSplineShape(
                                        values: viewModel.weightChartDisplayValues,
                                        isLine: true,
                                        valueFloor: viewModel.weightChartValueFloor,
                                        valueSpan: viewModel.weightChartValueSpan
                                    )
                                        .stroke(
                                            LinearGradient(
                                                colors: [Color.pink.opacity(0.8), Color.pink.opacity(0.4)],
                                                startPoint: .leading,
                                                endPoint: .trailing
                                            ),
                                            lineWidth: 2
                                        )
                                    
                                    let values = viewModel.weightChartDisplayValues
                                    let step = proxy.size.width / CGFloat(max(values.count, 1))
                                    let floor = viewModel.weightChartValueFloor
                                    let span = viewModel.weightChartValueSpan
                                    ForEach(Array(values.enumerated()), id: \.offset) { index, value in
                                        let x = (CGFloat(index) + 0.5) * step
                                        let normalizedY = 1.0 - ((value - floor) / span)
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
                    
                    HStack {
                        Spacer().frame(width: 30)
                        HStack {
                            ForEach(viewModel.bodySignalXAxisLabels, id: \.self) { label in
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
    var valueFloor: CGFloat = 25
    var valueSpan: CGFloat = 50

    func path(in rect: CGRect) -> Path {
        var path = Path()
        guard values.count > 1 else { return path }

        let step = rect.width / CGFloat(values.count)
        var corePoints: [CGPoint] = []

        for (index, value) in values.enumerated() {
            let x = (CGFloat(index) + 0.5) * step
            let normalizedY = 1.0 - ((value - valueFloor) / valueSpan)
            let y = normalizedY * rect.height
            corePoints.append(CGPoint(x: x, y: y))
        }
        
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
