import Ignite
import Foundation

struct NavBar: HTML {
    @Environment(\.siteConfiguration) var config
    
    var body: some HTML { self }
    
    func render(context: PublishingContext) -> String {
        Group {
            NavigationBar {
                NavLink(target: HomePage(), context: context)
                NavLink(target: ProjectsPage(), context: context)
                NavLink("About", target: "", isSelected: false)
                NavLink("Let's chat", target: "", isSelected: false)
            } logo: {
                Text("KATYA TINMEY")
                    .fontWeight(.black)
                    .font(.title4)
            }
            .navigationItemAlignment(.trailing)
            .position(.fixedTop)
            .background(.peach)
            .frame(minHeight: 100)
        }
        .frame(height: 100)
        .background(.peach)
        .render(context: context)
    }
}

struct NavLink: HTML, NavigationItem {
    var text: String
    var target: String
    var isSelected: Bool
    
    init(_ text: String, target: String, isSelected: Bool) {
        self.text = text
        self.target = target
        self.isSelected = isSelected
    }

    init(target: any StaticLayout, context: PublishingContext) {
        let text = target.title
        let isSelected = if let currentPath = context.currentRenderingPath {
            currentPath
                .components(separatedBy: "/")[1...]
                .map { "/" + $0 }
                .first == target.path
        } else {
            false
        }
        self.init(text, target: target.path, isSelected: isSelected)
    }
    
    var body: some HTML {
         Link(content, target: target)
    }
    
    var textElement: some HTML {
        Text(text)
            .font(.callToActionButton)
            .padding(.vertical, 4)
            .padding(.horizontal, 10)
            .margin(0)
            .customBorder(width: 1, color: nil)
            .hoverEffect { element in
                element
                    .cornerRadius(50)
                    .customBorder(width: 1, color: isSelected ? nil : .black)
            }
    }
    
    @HTMLBuilder
    var content: some HTML {
        if !isSelected {
            textElement
        } else {
            Group {
                textElement
                Span()
                    .style("height: 8px")
                    .style("width: 8px")
                    .style("display: inline-block")
                    .style("position: absolute")
                    .style("bottom: -6px")
                    .background(.black)
                    .cornerRadius("50%")
            }
            .style("display: inline-flex")
            .style("flex-direction: column")
            .style("justify-content: center")
            .style("align-items: center")
            .style("gap: 2px")
            .style("position: relative")
        }
    }
}
