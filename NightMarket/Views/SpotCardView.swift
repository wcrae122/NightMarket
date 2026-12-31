import SwiftUI

/// 自訂形狀：上方圓拱、下方平直，用來裁切小吃照片。
struct ArchShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.midY))
        path.addArc(
            center: CGPoint(x: rect.midX, y: rect.midY),
            radius: rect.width / 2,
            startAngle: .degrees(180),
            endAngle: .degrees(0),
            clockwise: false
        )
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}

/// 小吃卡片：照片 + 名稱 + 夜市 + 評分，用 property 客製。
struct SpotCardView: View {
    let spot: Spot

    var body: some View {
        HStack(alignment: .center, spacing: 16) {
            Image(spot.image)
                .resizable()
                .scaledToFill()
                .frame(width: 104, height: 116)
                .clipShape(ArchShape())
                .overlay(alignment: .topTrailing) {
                    Image(systemName: spot.symbol)
                        .font(.system(size: 11, weight: .bold))
                        .foregroundStyle(.white)
                        .padding(6)
                        .background(Theme.brand, in: Circle())
                        .padding(6)
                }

            VStack(alignment: .leading, spacing: 6) {
                Text(spot.name)
                    .font(.rounded(20, weight: .heavy))
                    .foregroundStyle(Theme.ink)

                HStack(spacing: 4) {
                    Image(systemName: "mappin.and.ellipse")
                    Text(spot.nightMarket)
                }
                .font(.rounded(13, weight: .medium))
                .foregroundStyle(Theme.inkSecondary)

                HStack(spacing: 6) {
                    Image(systemName: "star.fill")
                        .foregroundStyle(.yellow)
                    Text(String(format: "%.1f", spot.rating))
                        .font(.rounded(14, weight: .bold))
                        .foregroundStyle(Theme.ink)
                    Text(spot.price)
                        .font(.rounded(13, weight: .semibold))
                        .foregroundStyle(Theme.brand)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(Theme.tagFill, in: Capsule())
                }

                Text(spot.note)
                    .font(.rounded(13))
                    .foregroundStyle(Theme.inkSecondary)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 0)
        }
        .padding(14)
        .background(Theme.card, in: RoundedRectangle(cornerRadius: Theme.corner, style: .continuous))
        .shadow(color: .black.opacity(0.06), radius: 10, y: 4)
    }
}
