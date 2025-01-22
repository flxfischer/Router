import SwiftUI
import PlaygroundSupport

struct Preview: View {
    var body: some View {
        TheView(title: "ROOOOT")
            .routed()
    }
}

PlaygroundPage.current.liveView = UIHostingController(rootView: Preview())
