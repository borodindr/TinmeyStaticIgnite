import Foundation
import Ignite

struct HomePage: StaticLayout {
    var title = "Home"
    var path = "/"
    var image: URL? {
        URL(static: "/images/about/about-me.jpg")
    }
    var description: String {
        "This is Home page"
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
        
        // >>> EXAMPLES
//        Divider()
//        fontExamples
//            .margin(.top, 200)
        // <<< END
    }

    var titleText: some HTML {
        Text("Digital Designer")
            .font(.title1)
    }

    var descriptionText: some HTML {
        Text("Hey, I’m Katya Tinmey, a UI+UX designer with over 8 years of design experience, currently focused on redesigning an intuitive e-commerce website for B2B and B2C users at UPLIFT Desk. Based in Austin, Texas.")
            .font(.bodyExtraLarge)
            .margin(.top, 40)
            .style("margin-left: auto")
            .style("margin-right: auto")
            .frame(maxWidth: 900)
    }

    var ctaButtons: some HTML {
        Section {
            CTAButton("Get in touch", target: "mailto:katya@tinmey.com", style: .primary)
            
            CTAButton("See resume", target: "", style: .secondary)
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

extension HomePage {
    var fontExamples: some HTML {
        Group {
            Text("👷‍♂️ 🏗️ 🚧 Playground")
                .font(.title1)
                .margin(.bottom, 50)
            Section {
                Group {
                    Text("Fonts")
                        .font(.title3)
                        .margin(.bottom, 30)
                    ForEach(Font.Style.allCases) { font in
                        Text("Example of \(font.rawValue)")
                            .font(font)
                    }
                }
                
                Group {
                    Text("Font weight")
                        .font(.title3)
                        .margin(.bottom, 30)
                    ForEach(Font.Weight.allCases) { fontWeight in
                        Text("Example of \(fontWeight) (\(fontWeight.rawValue))")
                            .fontWeight(fontWeight)
                    }
                }
            }
        }
        .horizontalAlignment(.center)
        .class("container")
    }
}
