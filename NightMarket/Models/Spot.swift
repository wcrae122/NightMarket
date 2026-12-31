import Foundation
import CoreLocation

/// 一道私藏小吃。
struct Spot: Identifiable {
    let id = UUID()
    let name: String
    let nightMarket: String
    let image: String
    let rating: Double
    let price: String
    let symbol: String
    let note: String
}

/// 走訪過的夜市，用來放上地圖。
struct NightMarketSpot: Identifiable {
    let id = UUID()
    let name: String
    let city: String
    let symbol: String
    let coordinate: CLLocationCoordinate2D
}

/// 個人檔案與統計數字。
struct Foodie {
    let englishName: String
    let name: String
    let tagline: String
    let avatar: String
    let cover: String
    let stats: [Stat]
}

/// 統計列上的單一項目。
struct Stat: Identifiable {
    let id = UUID()
    let symbol: String
    let value: String
    let label: String
}

// MARK: - Sample data

extension Foodie {
    static let sample = Foodie(
        englishName: "Night Bite",
        name: "夜市小吃貨",
        tagline: "白天是普通大學生，晚上是夜市地圖。",
        avatar: "bubbletea",
        cover: "nightmarket",
        stats: [
            Stat(symbol: "moon.stars.fill", value: "12", label: "走訪夜市"),
            Stat(symbol: "fork.knife", value: "87", label: "吃過攤位"),
            Stat(symbol: "heart.fill", value: "No.1", label: "最愛小吃")
        ]
    )
}

extension Spot {
    static let samples: [Spot] = [
        Spot(name: "蚵仔煎", nightMarket: "士林夜市", image: "oyster", rating: 4.8, price: "$70",
             symbol: "flame.fill", note: "外皮焦香、醬料微甜，每次去必排。"),
        Spot(name: "香雞排", nightMarket: "逢甲夜市", image: "chicken", rating: 4.6, price: "$85",
             symbol: "fork.knife", note: "現炸厚切，灑上胡椒鹽就完美。"),
        Spot(name: "臭豆腐", nightMarket: "花園夜市", image: "tofu", rating: 4.5, price: "$65",
             symbol: "sparkles", note: "酥脆外皮配台式泡菜，越吃越涮嘴。"),
        Spot(name: "地瓜球", nightMarket: "公館夜市", image: "sweetpotato", rating: 4.7, price: "$40",
             symbol: "heart.fill", note: "剛起鍋最療癒，邊走邊吃剛剛好。"),
        Spot(name: "珍珠奶茶", nightMarket: "饒河街夜市", image: "bubbletea", rating: 4.9, price: "$60",
             symbol: "cup.and.saucer.fill", note: "半糖少冰，奶香與茶香剛剛好平衡。")
    ]
}

extension NightMarketSpot {
    static let samples: [NightMarketSpot] = [
        NightMarketSpot(name: "士林夜市", city: "台北", symbol: "moon.stars.fill",
                        coordinate: CLLocationCoordinate2D(latitude: 25.0880, longitude: 121.5245)),
        NightMarketSpot(name: "逢甲夜市", city: "台中", symbol: "sparkles",
                        coordinate: CLLocationCoordinate2D(latitude: 24.1772, longitude: 120.6466)),
        NightMarketSpot(name: "花園夜市", city: "台南", symbol: "star.fill",
                        coordinate: CLLocationCoordinate2D(latitude: 23.0106, longitude: 120.2116))
    ]
}
