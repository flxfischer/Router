import SwiftUI

enum ViewSpecError: Error {
    case caseNotFound
}

public enum ViewSpec: Equatable, Hashable {
    case theView(title: String)
}

extension ViewSpec: Identifiable {
    public var id: Self { self }
}

extension ViewSpec {
    @ViewBuilder
    var view: some View {
        switch self {
        case .theView(let title): TheView(title: title)
        }
    }
    
    var description: String {
        switch self {
        case .theView(let title): title
        }
    }
}

