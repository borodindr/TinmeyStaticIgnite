import Foundation
import Ignite

struct HomePage: StaticLayout {
    var title = "Home"
    var path = "/"

    var body: some HTML {
        gradientContainer {
            Group {
                titleText
                descriptionText
                ctaButtons
            }
            .horizontalAlignment(.center)
        }
        
        fillContainer {
            workTools
        }
        
        ProjectsList(limit: 4)
        
        // >>> EXAMPLES
//        Divider()
//        fontExamples
//            .margin(.top, 200)
        // <<< END
    }

    func gradientContainer(content: () -> some HTML) -> some HTML {
        Group {
            content()
                .class("container")
        }
        .gradientBackground(
            .linear(colors: [.peach, .sky, .olive], startPoint: .top, endPoint: .center)
        )
        .padding(.top, 80)
    }

    func fillContainer(content: () -> some HTML) -> some HTML {
        Group {
            content()
                .class("container")
        }
        .padding(.top, 80)
        .padding(.bottom, 100)
        .background(.olive)
    }

    var titleText: some HTML {
        Text("Digital Designer")
            .font(.title1)
    }

    var descriptionText: some HTML {
        Text("Hey, I’m Katya Tinmey, a UI+UX designer with over 8 years of design experience, currently focused on redesigning an intuitive e-commerce website for B2B and B2C users at UPLIFT Desk. Based in Austin, Texas.")
            .font(.bodyExtraLarge)
            .margin(.top, 40)
    }

    var ctaButtons: some HTML {
        Group {
            CTAButton("Get in touch", target: "", style: .primary)
            
            CTAButton("See resume", target: "", style: .secondary)
        }
        .style("display: flex")
        .style("justify-content: center")
        .style("align-items: center")
        .style("flex-wrap: wrap")
        .style("column-gap: 80px")
        .style("row-gap: 24px")
        .margin(.top, 80)
    }

    var workTools: some HTML {
        Group {
            Text("Tools I use for my daily work")
                .font(.title2)

            Section {
                WorkTool(tool: .figma)
                WorkTool(tool: .xd)
                WorkTool(tool: .illustrator)
                WorkTool(tool: .photoshop)
                WorkTool(tool: .inDesign)
                WorkTool(tool: .proCreate)
            }
            .margin(.top, 24)
        }
        .horizontalAlignment(.center)
        .background(.white.opacity(0.4))
        .cornerRadius(25)
        .padding(50)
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
