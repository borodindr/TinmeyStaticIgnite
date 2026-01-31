//
//  File.swift
//  IgniteStarter
//
//  Created by Dmitry Borodin on 1/9/25.
//

import Ignite

struct AboutPage: StaticPage {
    @Environment(\.site) private var site
    
    var title: String = "About"
    var path: String = "/about"
    var image: URL? {
        site.url.appending(path: "/images/about/about.jpg")
    }
    var description: String {
        "Learn more about me, a UX Designer with a passion for solving complex problems through thoughtful design. Explore my journey, philosophy, and the skills that drive my work."
    }

    var body: some HTML {
        Section {
            GradientContainer {
                Section {
                    header
                    subtitle
                }
                .horizontalAlignment(.center)
                .padding(.vertical, 120)
            }
            .margin(.bottom, 100)
            
            Section {
                aboutImage
                mainText
            }
            .class("container")
            .class("main-text")
            .frame(maxWidth: 800)
            .padding(.horizontal, 20)
            
            FillContainer {
                Section {
                    WorkTools()
                }
                .padding(.top, 100)
                .padding(.bottom, 24)
            }
            
            FillContainer {
                Section {
                    Section {
                        Text("My Process")
                            .margin(.bottom, 24)
                            .font(.title2)
                        Text("Get an inside look into my creative process and see what's come along.")
                    }
                    .horizontalAlignment(.center)
                    .margin(.bottom, 40)
                    
                    cardsList
                }
                .class("process")
                .padding(.top, 100)
            }
        }
        .class("about")
    }
    
    var header: some HTML {
        Text("How I got here and what I stand for")
            .margin(.bottom, 48)
            .font(.title1)
    }
    
    var subtitle: some HTML {
        Text("Hey, I’m Katya Tinmey.")
            .font(.bodyExtraLarge)
    }

    var aboutImage: some InlineElement {
        Image("/images/about/about.jpg", description: "Photo of Katya Tinmey")
            .resizable()
            .frame(maxHeight: 390)
            .horizontalAlignment(.center)
            .margin(.bottom, 40)
    }
    
    @HTMLBuilder
    var mainText: some HTML {
        Text(
        """
        I was born and raised in the snowy mountains of Siberia (Republic of Tuva) and now call the sunny, vibrant city of Austin, Texas, home.
        """
        )
        Text(
        """
        My curiosity about people and creativity led me to earn a Master’s degree in Communication Design, travel to different parts of the world, and learn how design connects with the human experience. Over the years, I’ve worked as a book cover designer, UX designer, brand designer, and web designer, gaining experience with all kinds of clients, budgets, and goals. 
        """
        )
        Text(
        """
        I approach design with a mix of bold ideas, attention to detail, and a playful attitude. My goal is to create work that connects with people, makes them curious, and leaves an impression.
        """
        )
        Text(
        """
        When I’m not designing, I’m probably drinking matcha and drawing in local book store, walking my dogs, or traveling the world—always finding ways to stay creative and active.
        """
        )
        .margin(.bottom, 32)
        
        Text("Available for freelance.")
        Text {
            Link.email
                .role(.dark)
        }
    }
    
    var cardsList: some HTML {
        Section {
            ForEach(cards) {
                cardView($0)
            }
        }
        .style(.display, "flex")
        .style(.flexWrap, "wrap")
        .style(.flexDirection, "row")
        .style(.justifyContent, "center")
        .style(.alignItems, "flex-start")
        .style(.gap, "24px")
        .margin(.top, 80)
    }
    
    func cardView(_ card: Card) -> some HTML {
        Section {
            Section {
                Text(card.number)
                    .style(.fontSize,"48px")
                    .style(.lineHeight, "60px")
                    .fontWeight(.black)
                    .foregroundStyle(.olive)
                    .margin(.bottom, 16)
                    .padding(0)
                
                Text(card.title)
                    .font(.title3)
                    .margin(.bottom, 4)
                
                Text(card.subtitle)
                    .margin(.bottom, 4)
            }
            .horizontalAlignment(.leading)
            .frame(alignment: .top)
        }
        .background(.white)
        .cornerRadius(10)
        .padding(16)
        .frame(height: 300)
        .class("process-card")
        .style(.flexGrow, "1")
        .style(.flexShrink, "0")
        .style(.flexBasis, "30%")
        .style(.flexDirection, "column")
    }

    var cards: [Card] {
        [
            Card(
                number: "01",
                title: "Problem Analysis",
                subtitle: "Meet with stakeholders to understand goals, constraints, and project scope."
            ),
            Card(
                number: "02",
                title: "Research",
                subtitle: "Research the target audience, their pain points, competitors, and best practices to uncover gaps and opportunities."
            ),
            Card(
                number: "03",
                title: "Ideation",
                subtitle: "Brainstorm ideas and exploring multiple approaches, from conventional to out-of-the-box solutions."
            ),
            Card(
                number: "04",
                title: "Designing Solutions",
                subtitle: "Create wireframes to define layouts and interactions, then apply visual design principles to produce high-fidelity mockups."
            ),
            Card(
                number: "05",
                title: "Testing & Iteraction",
                subtitle: "Collaborate with developers for accurate implementation and test the product post-development to address bugs and design inconsistencies."
            ),
            Card(
                number: "06",
                title: "Launch & Learn",
                subtitle: "Monitor user feedback and analytics post-launch to identify areas for improvement and future iterations."
            ),
        ]
    }
    
    struct Card {
        var number: String
        var title: String
        var subtitle: String
    }
}
