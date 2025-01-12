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
    var name = "Katya Tinmey"
    var titleSuffix = " – Tinmey" // <<< Review
    var url = URL(static: "https://www.tinmey.com")
    var favicon: URL? = URL(static: "images/favicon.svg")
    var homePage = HomePage()
//    var layout = SiteLayout()
    var layout: some Layout {
        SiteLayout()
    }
    var staticLayouts: [any StaticLayout] {
        ProjectsPage()
        AboutPage()
    }
    var darkTheme: (any Theme)? = nil //SiteTheme()
    var lightTheme: (any Theme)? = SiteTheme()
}

/*
 Site name?
 
 */
