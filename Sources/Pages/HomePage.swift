import Foundation
import Ignite

struct HomePage: StaticPage {
    @Environment(\.site) private var site
    
    var title = "Home"
    var path = "/"
    var image: URL? {
        site.url.appending(path: "/images/about/about.jpg")
    }
    var description: String {
        "Explore my portfolio as a UX/UI designer based in Austin, TX. I blend user-centered design, visual creativity, research, strategy, and technology to craft seamless digital experiences."
    }

    var body: some HTML {
        GradientContainer {
            VStack(alignment: .center, spacing: 48) {
                VStack(alignment: .center, spacing: 24) {
                    titleText
                    descriptionText
                }
                ctaButtons
            }
            .padding(.vertical, 100)
        }
        
        ProjectsList(limit: 4)
    }

    var titleText: some HTML {
        Text("Hi, I am Katya Tinmey")
            .font(.title1)
            .style(.textAlign, "center")
    }

    var descriptionText: some HTML {
        Text("UX/UI designer with 10+ years of experience creating scalable digital products that balance user needs, business goals, and technical constraints across complex B2B and consumer platforms.")
            .font(.bodyLarge)
            .style(.marginLeft, "auto")
            .style(.marginRight, "auto")
            .frame(maxWidth: 800)
            .style(.textAlign, "center")
    }

    var ctaButtons: some HTML {
        Section {
            CTAButton("Get in touch", target: mailto, style: .primary)
            CTAButton("About", target: AboutPage().path, style: .secondary)
//            CTAButton(
//                "See resume",
//                target: "https://drive.google.com/file/d/1tOF5KL3jzmwk_34jPq-zoLlAziTItSA_/view",
//                style: .secondary,
//                openInNewTab: true
//            )
        }
        .style(.display, "flex")
        .style(.justifyContent, "center")
        .style(.alignItems, "center")
        .style(.flexWrap, "wrap")
        .style(.columnGap, "80px")
        .style(.rowGap, "24px")
    }
}
