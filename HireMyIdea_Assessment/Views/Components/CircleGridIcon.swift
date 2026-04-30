import SwiftUI

struct CircleGridIcon: View {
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
