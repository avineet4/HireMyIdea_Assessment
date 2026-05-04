import SwiftUI

struct LifestyleImpactCardView: View {
    let viewModel: InsightsViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text(viewModel.lifestyleImpactTitle)
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(Color.primary)
                .padding(.leading, 4)

            VStack(alignment: .leading, spacing: 24) {
                // Header
                HStack {
                    Text(viewModel.correlationStrengthTitle)
                        .font(.system(size: 16, weight: .medium))
                        .foregroundStyle(Color.primary)
                    Spacer()
                    // 4 months button
                    HStack(spacing: 4) {
                        Text(viewModel.lifestyleTimeRange)
                        Image(systemName: "chevron.down")
                    }
                    .font(.system(size: 12, weight: .regular))
                    .foregroundStyle(Color.secondary)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Color.secondary.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 6))
                }

                // Grid of Factors
                VStack(spacing: 14) {
                    ForEach(viewModel.lifestyleRows) { row in
                        impactRow(row.title, progress: row.progress, colorHex: row.colorHex)
                    }
                }
            }
            .padding(20)
            .frame(width: 373, height: 192)
            .background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
            .shadow(color: .black.opacity(0.04), radius: 10, x: 0, y: 4)
        }
    }

    private func impactRow(_ title: String, progress: CGFloat, colorHex: String) -> some View {
        let totalBlocks = viewModel.lifestyleCorrelationBlockCount
        let activeBlocks = viewModel.lifestyleCorrelationActiveBlockCount(progress: progress)

        return HStack(spacing: 12) {
            Text(title)
                .font(.system(size: 11, weight: .medium))
                .foregroundStyle(Color.primary)
                .frame(width: 55, alignment: .leading)
            
            HStack(spacing: 4) {
                ForEach(0..<totalBlocks, id: \.self) { index in
                    RoundedRectangle(cornerRadius: 4)
                        .fill(
                            index < activeBlocks
                            ? AnyShapeStyle(
                                LinearGradient(
                                    colors: [Color(hex: colorHex), Color(hex: colorHex).opacity(0.3)],
                                    startPoint: index.isMultiple(of: 2) ? .leading : .trailing,
                                    endPoint: index.isMultiple(of: 2) ? .trailing : .leading
                                )
                            )
                            : AnyShapeStyle(Color.secondary.opacity(0.15))
                        )
                        .frame(height: 20)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
