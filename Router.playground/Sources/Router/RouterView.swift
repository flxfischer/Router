import SwiftUI

struct RouterView<Content: View>: View {
    @Bindable var router: Router
    private let content: Content
    
    init(router: Router = Router(), @ViewBuilder content: @escaping () -> Content) {
        self.router = router
        self.content = content()
    }
    
    var body: some View {
        NavigationStack(path: $router.path) {
            content
                .navigationDestination(for: ViewSpec.self) { viewSpec in
                    viewSpec.view
                        .environment(router)
                }
                .sheet(item: $router.sheet) { viewSpec in
                    viewSpec.view
                        .routed(router: router.childRouter)
                        .presentationDetents(router.presentationDetents)
                }
                .fullScreenCover(item: $router.fullScreen) { viewSpec in
                    viewSpec.view
                        .routed(router: router.childRouter)
                }
        }
    }
}

