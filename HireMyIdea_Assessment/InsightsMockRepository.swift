import Foundation

enum InsightsSeedData: Sendable {
    static let cycleTrendPages: [CycleTrendPage] = [
        CycleTrendPage(months: ["Jan", "Feb", "Mar", "Apr", "May", "Jun"], values: [28, 30, 28, 32, 28, 28]),
        CycleTrendPage(months: ["Jul", "Aug", "Sep", "Oct", "Nov", "Dec"], values: [29, 31, 28, 30, 29, 32]),
        CycleTrendPage(months: ["Jan", "Feb", "Mar", "Apr", "May", "Jun"], values: [27, 29, 31, 28, 30, 26])
    ]
}

actor InsightsMockRepository: Sendable {
    func fetchCycleTrendPages() async -> [CycleTrendPage] {
        try? await Task.sleep(for: .milliseconds(120))
        return await InsightsSeedData.cycleTrendPages
    }
}
