import SwiftUI

public struct TheView: View {
    @Environment(Router.self) private var router
    let title: String
    @State private var backgroundColor: Color = .random()
    
    public init(title: String) {
        self.title = title
    }
    
    public var body: some View {
        ScrollView {
            VStack {
                Text(router.pathDescription)
                    .font(.caption)
                Button("navigate") {
                    router.navigate(to: .theView(title: .randomTitle()))
                }
                Button("present") {
                    router.present(.theView(title: .randomTitle()), presentationDetents: [.medium, .large])
                }
                Button("fullscreen") {
                    router.fullScreen(.theView(title: .randomTitle()))
                }
                Button("dismiss") {
                    router.dismiss()
                }
                Button("back") {
                    router.navigateBack()
                }
                Button("pop to root") {
                    router.popToRoot()
                }
            }
            .frame(maxWidth: .infinity)
        }
        .navigationTitle(title)
        .background(backgroundColor)
    }
}

extension Color {
    static func random(randomOpacity: Bool = false) -> Color {
        Color(
            red: .random(in: 0.5...1),
            green: .random(in: 0.5...1),
            blue: .random(in: 0.5...1),
            opacity: randomOpacity ? .random(in: 0...1) : 1
        )
    }
}

extension String {
    static func randomTitle() -> String {
        [
            "Hugo",
            "Hans",
            "Jack",
            "Steve",
            "Tom",
            "Amad",
            "Rox",
            "Coleen",
            "Amanda"
        ][.random(in: 0...8)]
    }
}

