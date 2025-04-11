import Foundation
import Ignite

struct HomePage: StaticLayout {
    var title = "Home"
    var path = "/"
    var image: URL? {
        URL(static: "/images/about/about-me.jpg")
    }
    var description: String {
        "Explore my portfolio as a UX/UI designer based in Austin, TX. I blend user-centered design, visual creativity, research, strategy, and technology to craft seamless digital experiences."
    }

    var body: some HTML {
        GradientContainer {
            Section {
                titleText
                descriptionText
                ctaButtons
            }
            .horizontalAlignment(.center)
            .padding(.top, 80)
        }
        
        FillContainer {
            Section {
                WorkTools()
            }
            .padding(.top, 100)
            .padding(.bottom, 100)
        }
        
        ProjectsList(limit: 4)
    }

    var titleText: some HTML {
        Text("Digital Designer")
            .font(.title1)
    }

    var descriptionText: some HTML {
        Text("Hey, I’m Katya Tinmey, a UI+UX designer with over 9 years of design experience, currently focused on redesigning an intuitive e‑commerce website for B2B and B2C users at UPLIFT Desk. Based in Austin, Texas.")
            .font(.bodyExtraLarge)
            .margin(.top, 40)
            .style("margin-left: auto")
            .style("margin-right: auto")
            .frame(maxWidth: 900)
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
        .style("display: flex")
        .style("justify-content: center")
        .style("align-items: center")
        .style("flex-wrap: wrap")
        .style("column-gap: 80px")
        .style("row-gap: 24px")
        .margin(.top, 64)
    }
}
