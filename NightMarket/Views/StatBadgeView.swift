import SwiftUI

/// 統計列上的小卡：SF Symbol + 數字 + 說明，用 property 客製。
struct StatBadgeView: View {
    let stat: Stat

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: stat.symbol)
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(Theme.brand)
                .frame(width: 40, height: 40)
                .background(Theme.tagFill, in: Circle())

            Text(stat.value)
                .font(.rounded(20, weight: .heavy))
                .foregroundStyle(Theme.ink)

            Text(stat.label)
                .font(.rounded(12, weight: .medium))
                .foregroundStyle(Theme.inkSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .background(Theme.card, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .shadow(color: .black.opacity(0.05), radius: 8, y: 3)
    }
}
