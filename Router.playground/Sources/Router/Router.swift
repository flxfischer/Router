import SwiftUI

@Observable
public class Router {
    
    var path: [ViewSpec] = []
    var sheet: ViewSpec? {
        didSet {
            childRouter = sheet == nil ? nil : Router()
            childRouter?.parentRouter = self
        }
    }
    var fullScreen: ViewSpec? {
        didSet {
            childRouter = fullScreen == nil ? nil : Router()
            childRouter?.parentRouter = self
        }
    }
    var presentationDetents: Set<PresentationDetent> = []
    
    private(set) var childRouter: Router?
    var parentRouter: Router?
    
    public init() { }
    
    @discardableResult
    public func navigate(to viewSpec: ViewSpec) -> Router {
        path.append(viewSpec)
        return self
    }
    
    @discardableResult
    public func navigateBack() -> Router {
        _ = path.popLast()
        return self
    }
    
    @discardableResult
    public func popToRoot() -> Router {
        path.removeLast(path.count)
        return self
    }
    
    @discardableResult
    public func present(_ viewSpec: ViewSpec, presentationDetents: Set<PresentationDetent> = []) -> Router? {
        self.sheet = viewSpec
        self.presentationDetents = presentationDetents
        return childRouter
    }
    
    @discardableResult
    public func fullScreen(_ viewSpec: ViewSpec) -> Router? {
        fullScreen = viewSpec
        return childRouter
    }
    
    @discardableResult
    public func dismiss() -> Router? {
        parentRouter?.sheet = nil
        parentRouter?.fullScreen = nil
        parentRouter?.presentationDetents = []
        return parentRouter
    }
    
    var pathDescription: String {
        var string = path.map { $0.description }.joined(separator: "/")
        if let parentView = parentRouter?.sheet?.description ?? parentRouter?.fullScreen?.description {
            if string.isEmpty {
                string = parentView
            } else {
                string = parentView + "/" + string
            }
        }
        return string
    }
}


