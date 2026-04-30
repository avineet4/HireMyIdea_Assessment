import SwiftUI

struct LifestyleImpactCardView: View {
    let viewModel: InsightsViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(viewModel.lifestyleImpactTitle)
                .font(.system(size: 18, weight: .semibold))

            VStack(alignment: .leading, spacing: 12) {
                Text(viewModel.correlationStrengthTitle)
                    .font(.system(size: 13, weight: .regular))
                    .foregroundStyle(Color(hex: "#7E7A7F"))

                VStack(spacing: 10) {
                    ForEach(viewModel.lifestyleRows) { row in
                        impactRow(row.title, progress: row.progress)
                    }
                }

                Text(viewModel.lifestyleTimeRange)
                    .font(.system(size: 12, weight: .regular))
                    .foregroundStyle(Color(hex: "#8A868B"))
            }
            .padding(16)
            .background(.white.opacity(0.9))
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
    }

    private func impactRow(_ title: String, progress: CGFloat) -> some View {
        HStack(spacing: 10) {
            Text(title)
                .font(.system(size: 14, weight: .regular))
                .frame(width: 72, alignment: .leading)
            GeometryReader { proxy in
                ZStack(alignment: .leading) {
                    Capsule().fill(Color(hex: "#E9E7EA"))
                    Capsule()
                        .fill(Color(hex: "#B4A8DA"))
                        .frame(width: max(0, proxy.size.width * progress))
                }
            }
            .frame(height: 8)
        }
    }
}
