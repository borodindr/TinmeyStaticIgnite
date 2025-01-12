import Foundation
import Ignite

struct SiteLayout: Layout {
    @Environment(\.siteConfiguration) private var config

    var body: some HTML {
        HTMLDocument {
            HTMLHead(for: page, with: config) {
                // jquery
                Script(file: "https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js")
                // carousel
                Script(file: "https://cdn.jsdelivr.net/npm/@fancyapps/ui@5.0/dist/carousel/carousel.umd.js")
                MetaLink(href: "https://cdn.jsdelivr.net/npm/@fancyapps/ui@5.0/dist/carousel/carousel.css", rel: .stylesheet)
                // autoplay
                Script(file: "https://cdn.jsdelivr.net/npm/@fancyapps/ui@5.0/dist/carousel/carousel.autoplay.umd.js")
                MetaLink(href: "https://cdn.jsdelivr.net/npm/@fancyapps/ui@5.0/dist/carousel/carousel.autoplay.css", rel: .stylesheet)
                
                MetaLink(href: "/css/styles.css", rel: .stylesheet)
            }
            
            HTMLBody {
                NavBar()
                if page.description == "" {
                    Group(page.body)
                } else {
                    ProjectDetails(page: page)
                }
                Footer()
            }
        }
    }
}
