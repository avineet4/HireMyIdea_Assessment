import SwiftUI

struct CycleTrendsCardView: View {
    @Bindable var viewModel: InsightsViewModel
    @State private var cycleTrendPagingForward = true

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text(viewModel.cycleTrendsTitle)
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(Color.primary)
                .padding(.leading, 4)

            HStack(spacing: 8) {
                // Left Arrow
                Button(action: {
                    cycleTrendPagingForward = false
                    withAnimation(.easeInOut(duration: 0.38)) {
                        viewModel.cycleTrendShowPreviousPage()
                    }
                }) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 10, weight: .semibold))
                        .foregroundStyle(Color(hex: "#B4A8DA"))
                        .frame(width: 18, height: 18)
                        .background(
                            Circle().stroke(Color(hex: "#B4A8DA"), lineWidth: 1)
                        )
                }

                // Chart Area
                cycleTrendChartBlock
                    .id(viewModel.cycleTrendPageIndex)
                    .transition(cycleTrendPageTransition(forward: cycleTrendPagingForward))
                    .clipped()

                // Right Arrow
                Button(action: {
                    cycleTrendPagingForward = true
                    withAnimation(.easeInOut(duration: 0.38)) {
                        viewModel.cycleTrendShowNextPage()
                    }
                }) {
                    Image(systemName: "chevron.right")
                        .font(.system(size: 10, weight: .semibold))
                        .foregroundStyle(Color(hex: "#B4A8DA"))
                        .frame(width: 18, height: 18)
                        .background(
                            Circle().stroke(Color(hex: "#B4A8DA"), lineWidth: 1)
                        )
                }
            }
            .padding(20)
            .frame(width: 373, height: 237)
            .background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
            .shadow(color: .black.opacity(0.04), radius: 10, x: 0, y: 4)
        }
    }

    /// Right chevron: new page enters from trailing, old exits to leading. Left chevron: the reverse.
    private func cycleTrendPageTransition(forward: Bool) -> AnyTransition {
        if forward {
            AnyTransition.asymmetric(
                insertion: .move(edge: .trailing).combined(with: .opacity),
                removal: .move(edge: .leading).combined(with: .opacity)
            )
        } else {
            AnyTransition.asymmetric(
                insertion: .move(edge: .leading).combined(with: .opacity),
                removal: .move(edge: .trailing).combined(with: .opacity)
            )
        }
    }

    private var cycleTrendChartBlock: some View {
        ZStack {
            HStack(alignment: .bottom, spacing: 0) {
                ForEach(Array(viewModel.cycleTrendDisplayedValues.enumerated()), id: \.offset) { _, value in
                    VStack(spacing: 12) {
                        Text("\(value)")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundStyle(Color.primary)

                        // The composite bar
                        ZStack {
                            Capsule()
                                .fill(Color(hex: "#B4A8DA"))

                            VStack {
                                Spacer()
                                Capsule()
                                    .fill(Color(hex: "#E99597"))
                                    .frame(height: 40)
                                    .overlay(alignment: .bottom) {
                                        Image(systemName: "drop")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 10, height: 10)
                                            .foregroundStyle(.white)
                                            .padding(.bottom, 8)
                                    }
                            }

                            VStack {
                                Spacer().frame(height: 40)
                                Capsule()
                                    .fill(Color(hex: "#6E8C82"))
                                    .frame(height: 28)
                                    .overlay {
                                        Image(systemName: "sun.max")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 10, height: 10)
                                            .foregroundStyle(.white)
                                    }
                                Spacer()
                            }
                        }
                        .frame(width: 13, height: CGFloat(value) * 4.5)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.bottom, 20)
                }
            }
            .padding(.vertical, 8)

            // Grid Lines
            VStack(spacing: 0) {
                DashedLine().stroke(style: StrokeStyle(lineWidth: 1, dash: [4, 4]))
                    .foregroundStyle(Color.secondary.opacity(0.2)).frame(height: 1)
                Spacer()
                DashedLine().stroke(style: StrokeStyle(lineWidth: 1, dash: [4, 4]))
                    .foregroundStyle(Color.secondary.opacity(0.2)).frame(height: 1)
                Spacer()
                DashedLine().stroke(style: StrokeStyle(lineWidth: 1, dash: [4, 4]))
                    .foregroundStyle(Color.secondary.opacity(0.2)).frame(height: 1)

                HStack(alignment: .bottom, spacing: 27) {
                    ForEach(Array(viewModel.cycleTrendDisplayedMonths.enumerated()), id: \.offset) { _, month in
                        Text(month)
                            .font(.system(size: 11, weight: .regular))
                            .foregroundStyle(Color.primary)
                    }
                }
                .padding(.top, 13)
            }
            .padding(.top, 30)
        }
    }
}

struct DashedLine: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: 0, y: 0))
        path.addLine(to: CGPoint(x: rect.width, y: 0))
        return path
    }
}

#Preview {
    ContentView()
}
