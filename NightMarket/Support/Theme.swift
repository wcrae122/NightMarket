import SwiftUI

enum Theme {
    static let brand = Color("Brand")
    static let brandDeep = Color("BrandDeep")
    static let background = Color("Background")
    static let card = Color("Card")
    static let ink = Color("Ink")
    static let inkSecondary = Color("InkSecondary")
    static let tagFill = Color("TagFill")

    static let corner: CGFloat = 24
    static let titleFontName = "Pacifico-Regular"
}

extension Font {
    static func display(_ size: CGFloat) -> Font {
        .custom(Theme.titleFontName, size: size)
    }

    static func rounded(_ size: CGFloat, weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight, design: .rounded)
    }
}
