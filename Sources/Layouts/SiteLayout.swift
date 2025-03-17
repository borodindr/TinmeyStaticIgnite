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
                MetaTag(property: "og:type", content: "website")

                // Uncomment to take image from page.
                // if let image = page.image {
                //     let imageURL = TinmeySite.baseURL.appending(path: image.absoluteString)
                //     MetaTag(property: "og:image", content: imageURL)
                //     MetaTag(property: "twitter:image", content: imageURL)
                // }

                // Currently, using same image for every page.
                let imageURL = TinmeySite.baseURL.appending(path: "/images/about/about.jpg")
                MetaTag(property: "og:image", content: imageURL)
                MetaTag(property: "twitter:image", content: imageURL)

                MetaTag(property: "og:title", content: pageTitle)
                MetaTag(property: "twitter:title", content: pageTitle)
                
                MetaTag(property: "og:description", content: pageDescription)
                MetaTag(name: "twitter:description", content: pageDescription)
                
                MetaTag(property: "og:url", content: page.url)

                if let domain = configuration.url.removingWWW {
                    MetaTag(name: "twitter:domain", content: domain)
                }

                MetaTag(name: "twitter:card", content: "summary_large_image")
                MetaTag(name: "twitter:dnt", content: "on")
                
                // --- Custom tags
                
                // Analytics
                Analytics(.googleAnalytics(measurementID: "G-045L1SP9MX"))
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
            }
            
            HTMLBody {
                NavBar()
                Group(page.body)
                Footer()
            }
            .ignorePageGutters()
        }
    }
    
    var pageTitle: String {
        let pathComponents = page.url.pathComponents
        return if pathComponents.count > 2 {
            page.title
        } else {
            page.title + " | Katya Tinmey"
        }
    }

    var pageDescription: String {
        let pathComponents = page.url.pathComponents
        if pathComponents.count > 2 {
            let name = pathComponents.last!
            switch name {
            case "uplift-desk-cta-buttons":
                return "I helped establish the core elements of the UI system, including standardizing CTA buttons, to ensure a consistent and intuitive user experience across the platform."
            case "uplift-desk-pricing-guide":
                return "I developed the Wall Spaces Pricing Guide, an interactive tool that helps customers easily configure product pricing based on size, type, material, and features, providing clear information to support informed decisions and a smooth shopping experience."
            case "travel-converter":
                return "I developed a new iOS app for seamless conversion between imperial and metric units, addressing the challenges faced by immigrants and tourists adjusting to different measurement systems. "
            case "acubel-holistic-practice":
                return "I developed a fully responsive website for a traditional Chinese medicine clinic, transforming a basic landing page into a modern site optimized for both desktop and mobile, with design elements that align with the clinic's branding."
            case "j-app":
                return "I developed the 'Food Guide' feature for the J•App, offering detailed dish descriptions, ingredient lists, high-quality photos, and icons for allergens, meat types, and spiciness, improving the user experience and removing confusion when ordering Japanese cuisine."
            case "typography-in-japanese-posters":
                return "I spent a year studying Japanese typography for my Master’s thesis at HSE School of Art and Design (2019), identifying six key principles. This led to a book, a successful defense, and a grant from the Ishibashi Foundation, allowing me to continue my research in Japan, where I spent three months interviewing experts in 2022."
                
            case "uplift-desk-ui-library":
                return "Developed a comprehensive and accessible UI Library in Figma for UPLIFT Desk, improving design consistency, efficiency, and collaboration."

            case "uplift-desk-cart-page-redesign":
                return "Redesigned an e-commerce cart page to enhance UX, usability, and conversion rates by streamlining checkout and reducing friction."

            default:
                print("Unknown description for page \(name)")
                return "Hi, I’m Katya Tinmey, a UI+UX designer with over 8 years. Based in Austin, Texas."
            }
        } else {
            return page.description
        }
    }
}
