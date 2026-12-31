# NightMarket

以「台灣夜市美食地圖」為主題的 SwiftUI **About 頁面**，單頁可上下捲動。

## 畫面

- **Header**：封面照 + 圓形頭像（`ZStack` + 漸層）＋ 客製英文字型標題
- **統計列**：走訪夜市 / 吃過攤位 / 最愛小吃（`HStack` + property 客製小卡）
- **私藏清單**：五道小吃卡片（照片以自訂 `ArchShape` 裁切、SF Symbol 標籤、評分）
- **夜市足跡**：`Map` + `Marker` 標出土林、逢甲、花園夜市
- **頁尾**：`Text` 搭配 Markdown 語法，點擊文字即可開啟連結

## 使用技術

| 需求 | 實作 |
| --- | --- |
| SwiftUI | `NightMarketApp.swift`、`Views/` |
| 必要元件 | `VStack`、`HStack`、`ZStack`、`Text`、`Image`、`ScrollView` |
| Asset 圖片 + SF Symbol | `Assets.xcassets`（6 張照片）＋ `moon.stars.fill`、`fork.knife`、`star.fill` 等 |
| 多個 modifier | `.clipShape`、`.overlay`、`.shadow`、`.padding`、`.background`、`.tint`、`.mapStyle`… |
| 多個檔案定義 View | `HeaderView`、`StatBadgeView`、`SectionTitleView`、`SpotCardView`、`MapSectionView`、`FooterLinksView` |
| Property 客製 View | 每個子 View 以 `let spot / foodie / stat / markets` 等 property 傳入 |
| 加分：Dark mode | `Assets.xcassets` 內每個顏色都有 Any / Dark 兩色，自動跟隨系統 |
| 加分：Markdown 連結 | `FooterLinksView` 的 `Text("[Instagram](…) …")` |
| 加分：地圖 | `MapSectionView` 使用 MapKit `Map` + `Marker` |
| 加分：客製字型 | `Resources/Pacifico-Regular.ttf`，`Font.display(_:)` |
| 加分：自訂裁切形狀 | `ArchShape`（`SpotCardView.swift`） |

## 執行

1. 以 Xcode 開啟 `NightMarket.xcodeproj`
2. 選擇任一 iPhone 模擬器，按 Run

需求：Xcode 16 以上、iOS 18 以上。

## 素材來源

圖片皆取自 Wikimedia Commons，字型為 Google Fonts 的 Pacifico（OFL），詳見 [CREDITS.md](CREDITS.md)。

## 截圖

| 頁首 | 私藏清單 | 地圖與頁尾 |
| --- | --- | --- |
| ![頁首](docs/light.png) | ![私藏清單](docs/picks.png) | ![地圖與頁尾](docs/map.png) |
