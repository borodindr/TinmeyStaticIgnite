import Foundation
import Ignite

struct SiteLayout: Layout {
    @Environment(\.siteConfiguration) private var configuration
    @Environment(\.content) var content

    var body: some HTML {
        HTMLDocument {
            HTMLHead {
                // --- Standard tags
                MetaTag.utf8
                MetaTag.flexibleViewport

                if page.description.isEmpty == false {
                    MetaTag(name: "description", content: page.description)
                }

                if configuration.author.isEmpty == false {
                    MetaTag(name: "author", content: configuration.author)
                }

                MetaTag.generator
                Title(page.title)

                if configuration.useDefaultBootstrapURLs == .localBootstrap {
                    MetaLink.standardCSS
                } else if configuration.useDefaultBootstrapURLs == .remoteBootstrap {
                    MetaLink.remoteIconCSS
                }

                if configuration.builtInIconsEnabled == .localBootstrap {
                    MetaLink.iconCSS
                } else if configuration.builtInIconsEnabled == .remoteBootstrap {
                    MetaLink.remoteIconCSS
                }

                MetaLink(href: "/css/themes.min.css", rel: .stylesheet)
                MetaLink(href: "/css/media-queries.min.css", rel: .stylesheet)

                MetaLink(href: page.url, rel: "canonical")

                if let favicon = configuration.favicon {
                    MetaLink(href: favicon, rel: .icon)
                }
                
                // --- Social media tags
                
                MetaTag(property: "og:site_name", content: configuration.name)

                // Uncomment to take image from page.
                // if let image = page.image {
                //     let imageURL = TinmeySite.baseURL.appending(path: image.absoluteString)
                //     MetaTag(property: "og:image", content: imageURL)
                //     MetaTag(property: "twitter:image", content: imageURL)
                // }

                let imageURL = TinmeySite.baseURL.appending(path: "/images/og-image.jpg")
                MetaTag(property: "og:image", content: imageURL)
                MetaTag(property: "twitter:image", content: imageURL)

                MetaTag(property: "og:title", content: page.title)
                MetaTag(property: "twitter:title", content: page.title)
                
                MetaTag(property: "og:description", content: pageDescription)
                MetaTag(name: "twitter:description", content: pageDescription)
                
                MetaTag(property: "og:url", content: page.url)
                MetaTag(property: "og:type", content: "website")

                if let domain = configuration.url.removingWWW {
                    MetaTag(name: "twitter:domain", content: domain)
                }

                MetaTag(name: "twitter:card", content: "summary_large_image")
                MetaTag(name: "twitter:dnt", content: "on")
                
                // --- Custom tags
                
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
                // fancybox
                Script(file: "https://cdn.jsdelivr.net/npm/@fancyapps/ui@5.0/dist/fancybox/fancybox.umd.js")
                MetaLink(href: "https://cdn.jsdelivr.net/npm/@fancyapps/ui@5.0/dist/fancybox/fancybox.css", rel: .stylesheet)
                
                // local styles
                MetaLink(href: "/css/styles-v1.css", rel: .stylesheet)
                
//                MetaTag(property: "og:description", content: page.description)
//                MetaTag(name: "twitter:description", content: page.description)
            }
            
            HTMLBody {
                NavBar()
                Group(page.body)
                Footer()
            }
            .ignorePageGutters()
        }
    }

    var pageDescription: String {
        "Hi, I’m Katya Tinmey, a UI+UX designer with over 8 years. Based in Austin, Texas."
        
        // Uncomment t take description from pages.
//        let pathComponents = page.url.pathComponents
//        if pathComponents.count > 2 {
//            let name = pathComponents.last!
//            switch name {
//            case "uplift-desk-cta-buttons":
//                return "This is 1"
//            case "uplift-desk-pricing-guide":
//                return "This is 2"
//            case "j-app":
//                return "This is 3"
//            case "acubel-holistic-practice":
//                return "This is 4"
//            case "travel-converter":
//                return "This is 5"
//                
//            default:
//                print("Unknown description for page \(name)")
//                return "This is unknown"
//            }
//        } else {
//            return page.description
//        }
    }
}
