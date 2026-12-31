import SwiftUI

struct ContentView: View {
    private let foodie = Foodie.sample
    private let spots = Spot.samples
    private let markets = NightMarketSpot.samples

    var body: some View {
        ZStack {
            Theme.background
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 28) {
                    HeaderView(foodie: foodie)

                    HStack(spacing: 12) {
                        ForEach(foodie.stats) { stat in
                            StatBadgeView(stat: stat)
                        }
                    }

                    VStack(alignment: .leading, spacing: 14) {
                        SectionTitleView(title: "私藏清單", subtitle: "Picks")
                        ForEach(spots) { spot in
                            SpotCardView(spot: spot)
                        }
                    }

                    MapSectionView(markets: markets)

                    FooterLinksView()
                }
                .padding(.horizontal, 20)
                .padding(.top, 12)
                .padding(.bottom, 36)
                .frame(maxWidth: 560)
                .frame(maxWidth: .infinity)
            }
            .scrollIndicators(.hidden)
        }
    }
}

#Preview {
    ContentView()
}
