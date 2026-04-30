import SwiftUI

struct BottomTabBarView: View {
    let tabs: [BottomTab]

    var body: some View {
        HStack {
            HStack {
                ForEach(tabs) { tab in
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
