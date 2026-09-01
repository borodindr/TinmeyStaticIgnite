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
        
        ProjectsList(style: .home)
    }

    var titleText: some HTML {
        Text("UX Designer")
            .font(.title1)
            .style(.textAlign, "center")
    }

    var descriptionText: some HTML {
        VStack(spacing: 0) {
            Text("UX Lead · HCLTech × Gap Inc. · Texas, USA")
                .fontWeight(.bold)
            Text("I’m interested in why people do what they do and how that shapes the way we design.")
                .padding(.bottom, 20)
            Text("UX ↔ Visual")
                .fontWeight(.bold)
            Text("Technology ↔ People")
                .fontWeight(.bold)
            Text("Business ↔ Users")
                .fontWeight(.bold)
            Text("Design ↔ Human Behavior")
                .fontWeight(.bold)
                .padding(.bottom, 30)
            Text("10+ years in design · USA · Japan · Russia")
        }
        .font(.bodyLarge)
        .style(.marginLeft, "auto")
        .style(.marginRight, "auto")
        .frame(maxWidth: 800)
        .style(.textAlign, "center")
    }

    var ctaButtons: some HTML {
        Section {
            CTAButton("Works", target: ProjectsListPage().path, style: .primary)
            CTAButton("About", target: AboutPage().path, style: .secondary)
        }
        .style(.display, "flex")
        .style(.justifyContent, "center")
        .style(.alignItems, "center")
        .style(.flexWrap, "wrap")
        .style(.columnGap, "80px")
        .style(.rowGap, "24px")
    }
}
