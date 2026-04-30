import SwiftUI

struct BodyMetabolicCardView: View {
    @ObservedObject var viewModel: InsightsViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(viewModel.bodyMetabolicTitle)
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(Color(hex: "#1F1E20"))

            VStack(alignment: .leading, spacing: 14) {
                Text(viewModel.bodySignalsTitle)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(Color(hex: "#4A454B"))

                HStack(alignment: .bottom, spacing: 12) {
                    ForEach(viewModel.bodySignalLevels) { level in
                        VStack(spacing: 8) {
                            Text("\(level.value)")
                                .font(.system(size: 10, weight: .regular))
                                .foregroundStyle(Color(hex: "#8A868B"))
                            RoundedRectangle(cornerRadius: 8)
                                .fill(Color(hex: "#EADCE1"))
                                .frame(width: 20, height: CGFloat(level.value))
                        }
                    }
                    Spacer()
                }
                .frame(height: 96, alignment: .bottom)

                HStack {
                    ForEach(viewModel.bodySignalMonths, id: \.self) { month in
                        Text(month)
                            .font(.system(size: 10, weight: .regular))
                            .foregroundStyle(Color(hex: "#7A767B"))
                            .frame(maxWidth: .infinity)
                    }
                }

                HStack {
                    Text(viewModel.weightTitle)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(Color(hex: "#1F1E20"))
                    Text(viewModel.weightSubtitle)
                        .font(.system(size: 12, weight: .regular))
                        .foregroundStyle(Color(hex: "#8A868B"))
                    Spacer()
                    Picker("", selection: $viewModel.selectedWeightRange) {
                        ForEach(InsightsViewModel.WeightRange.allCases, id: \.self) { range in
                            Text(range.rawValue).tag(range)
                        }
                    }
                    .pickerStyle(.segmented)
                    .frame(width: 170)
                }
            }
            .padding(16)
            .background(.white.opacity(0.9))
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
    }
}
