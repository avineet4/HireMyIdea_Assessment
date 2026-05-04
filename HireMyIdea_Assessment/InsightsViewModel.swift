import CoreGraphics
import Foundation
import Observation

@Observable
@MainActor
final class InsightsViewModel {
    @ObservationIgnored private let insightsRepository = InsightsMockRepository()
    enum WeightRange: String, CaseIterable, Sendable {
        case monthly = "Monthly"
        case weekly = "Weekly"
    }

    var selectedWeightRange: WeightRange = .monthly

    func selectWeightRange(_ range: WeightRange) {
        selectedWeightRange = range
    }

    let screenTitle = "Insights"
    let heroDescription = "Based on your recent logs and symptom patterns."
    let heroScoreTitle = "Stability Score"
    let heroScoreValue = "78%"
    let heroMonths = ["Jan", "Feb", "Mar", "Apr"]
    let highlightedHeroMonth = "Mar"
    let heroCycleDurationAxisLabels = ["32d", "28d", "24d"]

    /// Horizontal position of the hero chart callout (center of highlighted month column).
    var heroChartHighlightXFraction: CGFloat {
        guard let index = heroMonths.firstIndex(of: highlightedHeroMonth) else {
            return 0.625
        }
        return (CGFloat(index) + 0.5) / CGFloat(max(heroMonths.count, 1))
    }
    let heroAmountLabels = ["24d", "28d", "32d"]
    let heroStatus = "Stability\nImproving"
    let cycleTrendsTitle = "Cycle Trends"
    let bodyMetabolicTitle = "Body & Metabolic Trends"
    let bodySignalsTitle = "Body Signals"
    let weightTitle = "Your weight"
    let weightSubtitle = "in kg"
    let symptomTrendsTitle = "Body Signals"
    let symptomTrendsCardHeading = "Symptom Trends"
    let symptomComparisonSubtitle = "Compared to last cycle"
    let lifestyleImpactTitle = "Lifestyle Impact"
    let correlationStrengthTitle = "Correlation Strength"
    let lifestyleTimeRange = "4 months"
    let stabilitySummaryTitle = "Stability Summary"
    let stabilitySummaryDescription = "You are trending toward better hormonal stability this month."

    let heroMonthlyBars: [HeroBar] = [
        HeroBar(height: 42, colorHex: "#FFC6D4", opacity: 0.45),
        HeroBar(height: 52, colorHex: "#CDB0FF", opacity: 0.50),
        HeroBar(height: 65, colorHex: "#8A61E8", opacity: 0.85),
        HeroBar(height: 58, colorHex: "#84B5A1", opacity: 0.55)
    ]

    private(set) var cycleTrendPageIndex: Int = 0

    private(set) var cycleTrendPages: [CycleTrendPage] = InsightsSeedData.cycleTrendPages

    func refreshCycleTrendData() async {
        let pages = await insightsRepository.fetchCycleTrendPages()
        guard !Task.isCancelled else { return }
        cycleTrendPages = pages
        if !pages.isEmpty {
            cycleTrendPageIndex = min(cycleTrendPageIndex, pages.count - 1)
        }
    }

    var cycleTrendDisplayedValues: [Int] {
        guard cycleTrendPageIndex < cycleTrendPages.count else { return [] }
        return cycleTrendPages[cycleTrendPageIndex].values
    }

    var cycleTrendDisplayedMonths: [String] {
        guard cycleTrendPageIndex < cycleTrendPages.count else { return [] }
        return cycleTrendPages[cycleTrendPageIndex].months
    }

    func cycleTrendShowPreviousPage() {
        let n = cycleTrendPages.count
        guard n > 0 else { return }
        cycleTrendPageIndex = (cycleTrendPageIndex - 1 + n) % n
    }

    func cycleTrendShowNextPage() {
        let n = cycleTrendPages.count
        guard n > 0 else { return }
        cycleTrendPageIndex = (cycleTrendPageIndex + 1) % n
    }
    let bodySignalLevels: [BodySignalLevel] = [25, 50, 75].map(BodySignalLevel.init(value:))
    let bodySignalMonths = ["Jan", "Feb", "Mar", "Apr", "May"]

    let symptomRows: [SymptomRow] = [
        SymptomRow(percentText: "31%", name: "Bloating", colorHex: "#B4A8DA"),
        SymptomRow(percentText: "21%", name: "Fatigue", colorHex: "#E99597"),
        SymptomRow(percentText: "17%", name: "Acne", colorHex: "#6E8C82"),
        SymptomRow(percentText: "30%", name: "Mood", colorHex: "#F5C3C4")
    ]

    var symptomDonutSegments: [SymptomDonutSegmentLayout] {
        InsightsChartGeometry.symptomDonutSegments(rows: symptomRows)
    }

    // Body & Metabolic Trends (example datasets for the toggle)
    let monthlyWeightValues: [Double] = [28, 45, 35, 75, 55]
    let weeklyWeightValues: [Double] = [55, 48, 39, 60, 37, 40, 39]

    /// Spline / scatter normalization (shared by chart and markers).
    let weightChartValueFloor: CGFloat = 25
    let weightChartValueSpan: CGFloat = 50
    let weightChartYAxisLabels = ["75", "50", "25"]

    var weightValues: [Double] {
        switch selectedWeightRange {
        case .monthly: monthlyWeightValues
        case .weekly: weeklyWeightValues
        }
    }

    var weightChartDisplayValues: [CGFloat] {
        weightValues.map { CGFloat($0) }
    }

    let monthlyBodySignalMonths = ["Jan", "Feb", "Mar", "Apr", "May"]
    let weeklyBodySignalDays = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]

    var bodySignalXAxisLabels: [String] {
        switch selectedWeightRange {
        case .monthly: monthlyBodySignalMonths
        case .weekly: weeklyBodySignalDays
        }
    }

    let lifestyleRows: [LifestyleImpactRow] = [
        LifestyleImpactRow(title: "Sleep", progress: 0.82, colorHex: "#B4A8DA"),
        LifestyleImpactRow(title: "Hydrate", progress: 0.62, colorHex: "#E99597"),
        LifestyleImpactRow(title: "Caffeine", progress: 0.41, colorHex: "#6E8C82"),
        LifestyleImpactRow(title: "Exercise", progress: 0.76, colorHex: "#F5C3C4")
    ]

    let lifestyleCorrelationBlockCount = 9

    func lifestyleCorrelationActiveBlockCount(progress: CGFloat) -> Int {
        Int((progress * CGFloat(lifestyleCorrelationBlockCount)).rounded())
    }

    let tabs: [BottomTab] = [
        BottomTab(iconName: "house", title: "Home", isSelected: false),
        BottomTab(iconName: "plus.square", title: "Track", isSelected: false),
        BottomTab(iconName: "sparkles", title: "Insights", isSelected: true)
    ]
}
