//
//  ProjectsList.swift
//  IgniteStarter
//
//  Created by Dmitry Borodin on 11/27/24.
//

import Ignite

struct ProjectsList: HTML {
    @Environment(\.articles) var articles
    var limit: Int?
    
    init(limit: Int? = nil) {
        self.limit = limit
    }
    
    var body: some HTML {
        Section {
            Section {
                subtitleText
                expertiseList
                titleText
                ctaHeader
                if limit != nil {
                    ctaButton
                }
                projectsList
                if limit != nil {
                    seeMoreButton
                }
                
                Text("Book Cover Design")
                    .font(.title2)
                    .margin(.top, 120)
                Text("In my past life as a book designer at Eksmo Publishing House, I brought stories to life through design and illustration, crafting covers and layouts for genres like non-fiction, sci-fi, young adult and etc. Hope you enjoy scrolling it!")
                    .margin(.top, 24)
                    .style(.marginLeft, "auto")
                    .style(.marginRight, "auto")
                    .frame(maxWidth: 900)
            }
            .horizontalAlignment(.center)
            .margin(.top, 64)
            .class("container")
            
            CoversCarousel()
        }
    }

    var titleText: some HTML {
        Text("Projects")
            .font(.title2)
            .margin(.top, 80)
    }

    var subtitleText: some HTML {
        Text("Areas of expertise")
            .font(.title2)
    }

    var expertiseList: some HTML {
        Section {
            ForEach(expertise) { text in
                expertiseText(text)
            }
        }
        .style(.display, "flex")
        .style(.justifyContent, "center")
        .style(.alignItems, "center")
        .style(.alignContent, "center")
        .style(.gap, "10px")
        .style(.flexWrap, "wrap")
        .margin(.top, 30)
    }

    func expertiseText(_ text: String) -> some HTML {
        Text(text)
            .font(.title5)
            .cornerRadius(15)
            .border(.black, width: 1)
            .padding(16)
            .style(.display, "flex")
            .style(.justifyContent, "center")
            .style(.alignItems, "center")
    }

    var ctaHeader: some HTML {
        Text("Get an inside look into my creative process and see what's come along.")
            .margin(.top, 24)
            .style(.marginLeft, "auto")
            .style(.marginRight, "auto")
            .frame(maxWidth: 900)
    }

    var ctaButton: some HTML {
        CTAButton("Show me all projects", target: ProjectsListPage().path)
            .style(.display, "flex")
            .style(.flexDirection, "column")
            .style(.alignItems, "center")
            .margin(.top, 48)
    }
    
    var projectsList: some HTML {
        Section {
            ForEach(projects) {
                ProjectPreview(article: $0)
            }
        }
        .style(.display, "flex")
        .style(.flexWrap, "wrap")
        .style(.flexDirection, "row")
        .style(.gap, "80px 100px")
        .margin(.top, 100)
    }

    var seeMoreButton: some HTML {
        CTAButton("See more", target: ProjectsListPage().path, style: .secondary)
            .frame(maxWidth: 250)
            .margin(.top, 64)
            .style(.marginLeft, "auto")
            .style(.marginRight, "auto")
    }
    
    var projects: [Article] {
        let projectsContents = articles
            .typed("projects")
            .sorted {
                $0.index < $1.index
            }
        return if let limit, projectsContents.count > limit {
            .init(projectsContents[0..<limit])
        } else {
            projectsContents
        }
    }

    var expertise: [String] {
        [
            "UX research",
            "UI design",
            "product design",
            "web design",
            "mobile app design",
            "wireframing",
            "prototyping",
            "interaction design (IxD)",
            "information architecture (ia)",
            "accessibility (a11y)",
            "iconography",
            "typography"
        ]
    }
}
