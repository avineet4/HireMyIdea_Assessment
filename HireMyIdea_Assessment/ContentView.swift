//
//  ContentView.swift
//  HireMyIdea_Assessment
//
//  Created by Avineet Singh on 30/4/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = InsightsViewModel()

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 16) {
                    heroCard
                    cycleTrendsCard
                    bodyMetabolicCard
                    symptomTrendsCard
                    lifestyleImpactCard
                    stabilitySummaryCard
                }
                .padding(.horizontal, 16)
                .padding(.top, 16)
                .padding(.bottom)
            }
            .background(alignment: .topLeading) {
                ZStack(alignment: .topLeading) {
                    Color(hex: "#F5FAF9")
                        .ignoresSafeArea()

                    Circle()
                        .fill(Color(hex: "#E99597"))
                        .frame(width: 170, height: 170)
                        .blur(radius: 85)
                        .offset(x: 210, y: 30)
                }
            }
            .safeAreaBar(edge: .bottom) {
                bottomTabBar
            }
            .navigationTitle(viewModel.screenTitle)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    CircleGridIcon()
                        .frame(width: 34, height: 34)
                }
                .sharedBackgroundVisibility(.hidden)
            }
        }
    }

    private var heroCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(viewModel.stabilitySummaryTitle)
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(Color(hex: "#1F1E20"))

            VStack(spacing: 10) {
                Text(viewModel.heroDescription)
                    .font(.system(size: 14, weight: .regular))
                    .foregroundStyle(Color(hex: "#6B676B"))

                HStack {
                    Text(viewModel.heroScoreTitle)
                        .font(.system(size: 16, weight: .regular))
                        .foregroundStyle(Color(hex: "#1F1E20"))
                    Spacer()
                    Text(viewModel.heroScoreValue)
                        .font(.system(size: 22, weight: .semibold))
                        .foregroundStyle(Color(hex: "#1F1E20"))
                }

                HStack(spacing: 12) {
                    ForEach(viewModel.heroMonthlyBars) { bar in
                        miniBar(height: bar.height, fill: Color(hex: bar.colorHex).opacity(bar.opacity))
                    }
                }
                .frame(maxWidth: .infinity, alignment: .center)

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

                Text(viewModel.heroStatus)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(Color(hex: "#1F1E20"))
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding(16)
            .background(.white.opacity(0.92))
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            .shadow(color: .black.opacity(0.06), radius: 18, x: 0, y: 8)
        }
    }

    private var cycleTrendsCard: some View {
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
            }
            .padding(16)
            .background(.white.opacity(0.9))
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
    }

    private var bodyMetabolicCard: some View {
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

    private var symptomTrendsCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(viewModel.symptomTrendsTitle)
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

    private var lifestyleImpactCard: some View {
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

    private var stabilitySummaryCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(viewModel.stabilitySummaryTitle)
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(Color(hex: "#1F1E20"))

            VStack(alignment: .leading, spacing: 8) {
                Text(viewModel.stabilitySummaryDescription)
                    .font(.system(size: 14, weight: .regular))
                    .foregroundStyle(Color(hex: "#676268"))
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.white.opacity(0.9))
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
    }

    private var bottomTabBar: some View {
        HStack {
            HStack {
                ForEach(viewModel.tabs) { tab in
                    tabItem(icon: tab.iconName, title: tab.title, selected: tab.isSelected)
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 14)
            .frame(maxWidth: 300)
            .background(
                Capsule()
                    .fill(
                        .white
                            .shadow(.inner(color: .black.opacity(0.2), radius: 4, x: 0, y: 0))
                            .shadow(.inner(color: .white.opacity(0.75), radius: 1.5, x: 0, y: 0))
                    )
            )

            Circle()
                .fill(
                    .white
                        .shadow(.inner(color: .black.opacity(0.2), radius: 4, x: 0, y: 0))
                        .shadow(.inner(color: .white.opacity(0.75), radius: 1.5, x: 0, y: 0))
                )
                .frame(width: 60, height: 60)
                .overlay(
                    Image(systemName: "plus")
                        .font(.system(size: 30))
                        .foregroundStyle(Color(hex: "#1F1E20"))
                )
        }
        .padding(.horizontal)
    }

    private func miniBar(height: CGFloat, fill: Color) -> some View {
        RoundedRectangle(cornerRadius: 9, style: .continuous)
            .fill(fill)
            .frame(width: 28, height: height)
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

    private func tabItem(icon: String, title: String, selected: Bool) -> some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 17, weight: .medium))
            Text(title)
                .font(.system(size: 12, weight: .regular))
        }
        .foregroundStyle(selected ? Color(hex: "#1F1E20") : Color.black.opacity(0.45))
        .frame(maxWidth: .infinity)
    }
}

private struct CircleGridIcon: View {
    var body: some View {
        VStack(spacing: 3.5) {
            HStack(spacing: 3.5) {
                iconDot(colorHex: "#B4A8DA")
                iconDot(colorHex: "#DCD9E7")
            }
            HStack(spacing: 3.5) {
                iconDot(colorHex: "#DCD9E7")
                iconDot(colorHex: "#B4A8DA")
            }
        }
    }

    private func iconDot(colorHex: String) -> some View {
        Circle()
            .fill(Color(hex: colorHex))
            .frame(width: 10, height: 10)
    }
}

private extension Color {
    init(hex: String) {
        let trimmed = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: trimmed).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch trimmed.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

#Preview {
    ContentView()
}
