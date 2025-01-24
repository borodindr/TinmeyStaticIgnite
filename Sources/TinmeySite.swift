import Foundation
import Ignite

@main
struct IgniteWebsite {
    static func main() async {
        let site = TinmeySite()

        do {
            try await site.publish()
        } catch {
            print(error.localizedDescription)
        }
    }
}

struct TinmeySite: Site {
    static var baseURL: URL { URL(static: "https://7fe549dd31391a.lhr.life") }
//    static var baseURL: URL { URL(static: "https://www.tinmey.com") }
    
    var author = "Katya Tinmey"
    var titleSuffix = " | Katya Tinmey"
    var name = "Katya Tinmey"
    var url = baseURL
    var homePage = HomePage()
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

/*
 3. Choose images for each page when sharing
 4. Choose description for each page when sharing
 
 og:title - page title. Takes from Page object
 og:type - doesn't exist now
 og:URL - current URL. done
 og:image - Takes from Page object. need to choose
 og:description - Takes from Page object. need to choose
 
 */
