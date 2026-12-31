import SwiftUI
import MapKit

/// 地圖區塊：用 Marker 標出走訪過的夜市。
struct MapSectionView: View {
    let markets: [NightMarketSpot]

    @State private var camera: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 24.05, longitude: 120.95),
            span: MKCoordinateSpan(latitudeDelta: 3.4, longitudeDelta: 1.8)
        )
    )

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionTitleView(title: "夜市足跡", subtitle: "Map")

            Map(position: $camera) {
                ForEach(markets) { market in
                    Marker(market.name, systemImage: market.symbol, coordinate: market.coordinate)
                        .tint(Theme.brand)
                }
            }
            .mapStyle(.standard(pointsOfInterest: .excludingAll))
            .frame(height: 280)
            .clipShape(RoundedRectangle(cornerRadius: Theme.corner, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: Theme.corner, style: .continuous)
                    .stroke(Theme.brand.opacity(0.15), lineWidth: 1)
            )

            HStack(spacing: 8) {
                ForEach(markets) { market in
                    Text("\(market.city) · \(market.name)")
                        .font(.rounded(12, weight: .semibold))
                        .foregroundStyle(Theme.brandDeep)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(Theme.tagFill, in: Capsule())
                }
            }
        }
    }
}
