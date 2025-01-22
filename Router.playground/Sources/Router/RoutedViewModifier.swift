import SwiftUI

struct RoutedViewModifier: ViewModifier {
    private let router: Router
    
    init(router: Router? = nil) {
        self.router = router ?? Router()
    }
    
    public func body(content: Content) -> some View {
        RouterView(router: router) {
            content
                .toolbar { closeButton }
                .environment(router)
        }
    }
    
    @ToolbarContentBuilder
    private var closeButton: some ToolbarContent {
        if router.parentRouter != nil {
            ToolbarItem {
                Button(role: .cancel) {
                    router.dismiss()
                } label: {
                    Image(systemName: "xmark.circle")
                }
            }
        }
    }
}

public extension View {
    func routed(router: Router? = nil) -> some View {
        self.modifier(RoutedViewModifier(router: router))
    }
}
