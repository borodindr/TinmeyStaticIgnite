import Ignite
import Foundation

struct NavBar: HTML {
    @Environment(\.page) var page
    
    var body: some HTML { self }
    
    func markup() -> Markup {
        Section {
            NavigationBar {
                NavLink(target: HomePage())
                NavLink(target: ProjectsListPage())
                NavLink(target: AboutPage())
                NavLink("Let's chat", target: mailto)
            } logo: {
                Span("KATYA TINMEY")
                    .fontWeight(.black)
                    .font(.title4)
            }
            .width(.viewport)
            .navigationItemAlignment(.trailing)
            .position(.fixedTop)
            .background(.peach)
            .frame(minHeight: 73)
        }
        .frame(height: 73)
        .background(.peach)
        .markup()
    }
}

struct NavLink: HTML, NavigationItem {
    var navigationBarVisibility: NavigationBarVisibility = .automatic
    
    @Environment(\.page) var page
    var text: String
    var target: String
    var isSelected: Bool {
        page.url.path
            .components(separatedBy: "/")[1...]
            .map { "/" + $0 }
            .first == target
    }
    var isPrimitive: Bool { true }
    
    init(_ text: String, target: String) {
        self.text = text
        self.target = target
    }

    init(target: any StaticPage) {
        self.init(target.title, target: target.path)
    }
    
    var body: some HTML {
        Link(selectedTextElement, target: target)
    }
    
    var textElement: some InlineElement {
        Span(text)
            .font(.callToActionButton)
            .padding(.vertical, 4)
            .padding(.horizontal, 10)
            .margin(0)
            .border(.clear, width: 1)
            .hoverEffect { element in
                element
                    .cornerRadius(50)
                    .border(isSelected ? .clear : .black, width: 1)
            }
    }
    
    var selectedTextElement: some InlineElement {
        Span {
            textElement
            if isSelected {
                Span()
                    .class("nav-button-dot")
            }
        }
        .style(.display, "inline-flex")
        .style(.flexDirection, "column")
        .style(.justifyContent, "center")
        .style(.alignItems, "center")
        .style(.gap, "2px")
        .style(.position, "relative")
        .margin(.vertical, 12)
    }
}
