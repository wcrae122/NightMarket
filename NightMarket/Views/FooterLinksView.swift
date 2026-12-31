import SwiftUI

/// 頁尾：Text 搭配 Markdown 語法，點擊文字即可打開連結。
struct FooterLinksView: View {
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "moon.stars.fill")
                .font(.system(size: 24))
                .foregroundStyle(Theme.brand)

            Text("深夜嘴饞時，歡迎來我的 [Instagram](https://www.instagram.com) 與 [GitHub](https://github.com) 晃晃，或到 [Medium](https://medium.com) 看完整食記。")
                .font(.rounded(15, weight: .medium))
                .foregroundStyle(Theme.inkSecondary)
                .multilineTextAlignment(.center)
                .lineSpacing(5)
                .tint(Theme.brand)

            Text("Made with SwiftUI · 2026")
                .font(.display(14))
                .foregroundStyle(Theme.brandDeep.opacity(0.75))
        }
        .padding(22)
        .frame(maxWidth: .infinity)
        .background(Theme.tagFill, in: RoundedRectangle(cornerRadius: Theme.corner, style: .continuous))
    }
}
