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
    var author = "Katya Tinmey"
    var titleSuffix = " – Tinmey"
    var name = "Katya Tinmey"
    var url = URL(static: "https://www.tinmey.com")
    var homePage = HomePage()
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

struct ProjectLayout: ContentLayout {
    
    var body: some HTML {
        ProjectDetails(content: content)
    }
    
}

/*
 1. Site name:
    1. Tinmey
    2. Katya Tinmey
    3. Tinmey Design
 2. Page title suffix where [title] is page title like Home or Projects. You see it in browser tab:
    1. [title] - Tinmey
    2. [title]|Tinmey
    3. [title] - Katya Tinmey
    4. [title]|Katya Tinmey
    5. [title] - Tinmey Design
    6. [title]|Tinmey Design
 3. Choose images for each page when sharing
 4. Choose description for each page when sharing
 
 
 
 og:title - page title. Takes from Page object
 og:type - doesn't exist now
 og:URL - current URL. done
 og:image - Takes from Page object. need to choose
 og:description - Takes from Page object. need to choose
 
 */
