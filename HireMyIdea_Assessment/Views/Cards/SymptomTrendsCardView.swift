import SwiftUI

struct SymptomTrendsCardView: View {
    let viewModel: InsightsViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(viewModel.bodySignalsTitle)
                .font(.system(size: 18, weight: .semibold))

            VStack(alignment: .leading, spacing: 12) {
                Text(viewModel.symptomComparisonSubtitle)
                    .font(.system(size: 12, weight: .regular))
                    .foregroundStyle(Color(hex: "#8A868B"))

                ForEach(viewModel.symptomRows) { row in
                    HStack {
                        Text(row.percentText)
                            .font(.system(size: 14, weight: .medium))
                            .foregroundStyle(Color(hex: "#1F1E20"))
                        Text(row.name)
                            .font(.system(size: 14, weight: .regular))
                            .foregroundStyle(Color(hex: "#5E5A5F"))
                        Spacer()
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 10)
                    .background(
                        LinearGradient(
                            colors: [Color(hex: row.colorHex), Color(hex: row.colorHex).opacity(0.35)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                        .opacity(0.35)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                }
            }
            .padding(16)
            .background(.white.opacity(0.9))
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
    }
}
