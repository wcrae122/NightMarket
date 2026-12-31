import SwiftUI

struct SectionTitleView: View {
    let title: String
    let subtitle: String

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 10) {
            Text(subtitle)
                .font(.display(24))
                .foregroundStyle(Theme.brand)
            Text(title)
                .font(.rounded(16, weight: .bold))
                .foregroundStyle(Theme.inkSecondary)
            Spacer()
        }
    }
}
