import Foundation
import Ignite

struct SiteLayout: Layout {
    @Environment(\.siteConfiguration) private var config

    var body: some HTML {
        HTMLDocument {
            HTMLHead(for: page, with: config) {
                // Meta Tags
                // OpenGraph
                // revisit: https://rankmath.com/kb/open-graph-meta-tags/#og-type
                MetaTag(property: "og:type", content: "website")
                // jquery
                Script(file: "https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js")
                // carousel
                Script(file: "https://cdn.jsdelivr.net/npm/@fancyapps/ui@5.0/dist/carousel/carousel.umd.js")
                MetaLink(href: "https://cdn.jsdelivr.net/npm/@fancyapps/ui@5.0/dist/carousel/carousel.css", rel: .stylesheet)
                // autoplay
                Script(file: "https://cdn.jsdelivr.net/npm/@fancyapps/ui@5.0/dist/carousel/carousel.autoplay.umd.js")
                MetaLink(href: "https://cdn.jsdelivr.net/npm/@fancyapps/ui@5.0/dist/carousel/carousel.autoplay.css", rel: .stylesheet)
                
//                MetaLink(href: "https://fonts.googleapis.com/css2?family=DM+Sans:ital,opsz,wght@0,9..40,100..1000;1,9..40,100..1000&display=swap", rel: .stylesheet)
                // local styles
                MetaLink(href: "/css/styles-v1.css", rel: .stylesheet)
            }
            
            HTMLBody {
                NavBar()
//                if page.description == "" {
                    Group(page.body)
//                } else {
//                    ProjectDetails(page: page)
//                }
                Footer()
            }
            .ignorePageGutters()
        }
    }
}
