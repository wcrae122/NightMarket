import SwiftUI

/// 頁首：封面照片 + 圓形頭像 + 名字，全部用 property 傳入。
struct HeaderView: View {
    let foodie: Foodie

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            ZStack(alignment: .bottomLeading) {
                Image(foodie.cover)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 260)
                    .clipped()
                    .overlay(
                        LinearGradient(
                            colors: [.clear, .black.opacity(0.78)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )

                HStack(alignment: .bottom, spacing: 16) {
                    Image(foodie.avatar)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 92, height: 92)
                        .clipShape(Circle())
                        .overlay(Circle().stroke(.white, lineWidth: 3))
                        .shadow(color: .black.opacity(0.25), radius: 8, y: 4)

                    VStack(alignment: .leading, spacing: 2) {
                        Text(foodie.englishName)
                            .font(.display(30))
                            .foregroundStyle(.white)
                        Text(foodie.name)
                            .font(.rounded(18, weight: .semibold))
                            .foregroundStyle(.white.opacity(0.92))
                    }
                }
                .padding(20)
            }
            .frame(height: 260)
            .clipShape(RoundedRectangle(cornerRadius: Theme.corner + 6, style: .continuous))
            .shadow(color: Theme.brand.opacity(0.18), radius: 16, y: 8)

            Text("\u{201C}\(foodie.tagline)\u{201D}")
                .font(.rounded(16, weight: .medium))
                .foregroundStyle(Theme.inkSecondary)
                .padding(.horizontal, 4)
        }
    }
}
