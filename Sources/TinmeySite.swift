import Foundation
import Ignite

@main
struct Website {
    static func main() async {
        let site = TinmeySite()

        do {
            try await site.publish()
        } catch {
            print(error.localizedDescription)
        }
    }
}

let mailto = "mailto:katya@tinmey.com?subject=Seeking collaboration"

struct TinmeySite: Site {
//    static var baseURL: URL { URL(static: "https://6cecf42beb6363.lhr.life") }
    static var baseURL: URL { URL(static: "https://www.tinmey.com") }
    
    var author = "Katya Tinmey"
    var titleSuffix = " | Katya Tinmey"
    var name = "Katya Tinmey"
    var url = baseURL
    var homePage = HomePage()
    var feedConfiguration: FeedConfiguration {
        FeedConfiguration(mode: .disabled, contentCount: 0)
    }
    var markdownRenderer: CustomMarkdownToHTML.Type {
        CustomMarkdownToHTML.self
    }
    var layout: some Layout {
        SiteLayout()
    }
    var darkTheme: Theme? = nil
    var lightTheme: Theme? = SiteTheme()
    var favicon: URL? = URL(static: "images/favicon.svg")
    var staticLayouts: [any StaticLayout] {
        ProjectsPage()
        AboutPage()
    }
    var contentLayouts: [any ContentLayout] {
        ProjectLayout()
    }
}
