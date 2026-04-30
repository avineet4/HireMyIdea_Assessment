import SwiftUI

struct CycleTrendsCardView: View {
    let viewModel: InsightsViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(viewModel.cycleTrendsTitle)
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(Color(hex: "#1F1E20"))

            VStack(alignment: .leading, spacing: 14) {
                HStack(alignment: .bottom, spacing: 12) {
                    ForEach(viewModel.cycleDayValues) { entry in
                        VStack(spacing: 8) {
                            Text("\(entry.value)")
                                .font(.system(size: 10, weight: .regular))
                                .foregroundStyle(Color(hex: "#7A767B"))
                            Capsule()
                                .fill(Color(hex: "#D5CBE6"))
                                .frame(width: 18, height: CGFloat(entry.value) * 1.5)
                        }
                        .frame(maxWidth: .infinity)
                    }
                }
                .frame(height: 96, alignment: .bottom)

                HStack {
                    ForEach(viewModel.cycleMonths, id: \.self) { month in
                        Text(month)
                            .font(.system(size: 10, weight: .regular))
                            .foregroundStyle(Color(hex: "#7A767B"))
                            .frame(maxWidth: .infinity)
                    }
                }
            }
            .padding(16)
            .background(.white.opacity(0.9))
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
    }
}
