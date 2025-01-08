import Foundation
import Ignite

struct SiteLayout: Layout {
    @Environment(\.siteConfiguration) private var config

    init() {
        print(page)
        print("\n")
    }

    var body: some HTML {
        HTMLDocument {
            HTMLHead(for: page, with: config) {
                MetaLink(href: "/css/styles.css", rel: .stylesheet)
            }
            
            HTMLBody {
                NavBar()
                if page.description == "" {
                    Group(page.body)
                } else {
                    ProjectPage(page: page)
                }
                Footer()
            }
        }
    }
}
