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
    var name = "Katya Tinmey"
    var titleSuffix = " – Tinmey" // <<< Review
    var url = URL(static: "https://www.tinmey.com")
    var author = "Katya Tinmey"
    var homePage = HomePage()
//    var layout = SiteLayout()
    var layout: some Layout {
        SiteLayout()
    }
    var contentLayouts: [any ContentLayout] {
        ProjectLayout()
    }
    var staticLayouts: [any StaticLayout] {
        ProjectsPage()
    }
    var darkTheme: (any Theme)? = nil //SiteTheme()
    var lightTheme: (any Theme)? = SiteTheme()
}
