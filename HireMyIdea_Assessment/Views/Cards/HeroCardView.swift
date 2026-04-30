import SwiftUI

struct HeroCardView: View {
    let viewModel: InsightsViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(viewModel.stabilitySummaryTitle)
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(Color(hex: "#1F1E20"))
                .padding(.trailing, 20)
                .frame(maxWidth: .infinity, alignment: .leading)

            VStack(spacing: 10) {
                Text(viewModel.heroDescription)
                    .font(.system(size: 14, weight: .regular))
                    .foregroundStyle(Color(hex: "#6B676B"))

                VStack {
                    Text(viewModel.heroScoreTitle)
                        .font(.system(size: 16, weight: .regular))
                        .foregroundStyle(Color(hex: "#1F1E20"))
                    Spacer()
                    Text(viewModel.heroScoreValue)
                        .font(.system(size: 22, weight: .semibold))
                        .foregroundStyle(Color(hex: "#1F1E20"))
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                HStack(spacing: 12) {
                    ForEach(viewModel.heroMonthlyBars) { bar in
                        RoundedRectangle(cornerRadius: 9, style: .continuous)
                            .fill(Color(hex: bar.colorHex).opacity(bar.opacity))
                            .frame(width: 28, height: bar.height)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .center)

                HStack {
                    ForEach(viewModel.heroAmountLabels, id: \.self) { amount in
                        Text(amount)
                            .font(.system(size: 10, weight: .regular))
                            .foregroundStyle(Color(hex: "#1F1E20"))
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }

                HStack {
                    ForEach(viewModel.heroMonths, id: \.self) { month in
                        Text(month)
                            .font(.system(size: 12, weight: month == viewModel.highlightedHeroMonth ? .medium : .regular))
                            .foregroundStyle(
                                month == viewModel.highlightedHeroMonth ? Color(hex: "#1F1E20") : Color(hex: "#8A868B")
                            )
                            .frame(maxWidth: .infinity)
                    }
                }

                // Text(viewModel.heroStatus)
                //     .font(.system(size: 13, weight: .medium))
                //     .foregroundStyle(Color(hex: "#1F1E20"))
                //     .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding(16)
            .background(.white.opacity(0.92))
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            .shadow(color: .black.opacity(0.06), radius: 18, x: 0, y: 8)
        }
    }
}
