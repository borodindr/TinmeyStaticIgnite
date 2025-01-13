//
//  ProjectsList.swift
//  IgniteStarter
//
//  Created by Dmitry Borodin on 11/27/24.
//

import Ignite

struct ProjectsList: HTML {
    @Environment(\.content) var content
    var limit: Int?
    
    init(limit: Int? = nil) {
        self.limit = limit
    }
    
    var body: some HTML {
        Section {
            Section {
                titleText
                subtitleText
                expertiseList
                if limit != nil {
                    ctaHeader
                    ctaButton
                }
                projectsList
                if limit != nil {
                    seeMoreButton
                }
            }
            .horizontalAlignment(.center)
            .margin(.top, 64)
            .class("container")
            
            coversCarousel
        }
    }

    var titleText: some HTML {
        Text("Projects")
            .font(.title2)
    }

    var subtitleText: some HTML {
        Text("Areas of expertise")
            .font(.title3)
            .margin(.top, 38)
    }

    var expertiseList: some HTML {
        Section {
            ForEach(expertise) { text in
                expertiseText(text)
            }
        }
        .style("display: flex")
        .style("justify-content: center")
        .style("align-items: center")
        .style("align-content: center")
        .style("gap: 10px")
        .style("flex-wrap: wrap")
        .margin(.top, 30)
    }

    func expertiseText(_ text: String) -> some HTML {
        Text(text)
            .font(.title5)
            .cornerRadius(15)
            .customBorder(width: 1, color: .black)
            .padding(16)
            .style("display: flex")
            .style("justify-content: center")
            .style("align-items: center")
    }

    var ctaHeader: some HTML {
        Text("Get an inside look into my creative process and see what's come along.")
            .margin(.top, 56)
    }

    var ctaButton: some HTML {
        CTAButton("Show me all projects", target: "")
            .style("display: flex")
            .style("flex-direction: column")
            .style("align-items: center")
            .margin(.top, 40)
    }
    
    var projectsList: some HTML {
        Section {
            ForEach(projects) {
                ProjectPreview(content: $0)
            }
        }
        .style("display: flex")
        .style("flex-wrap: wrap")
        .style("flex-direction: row")
        .style("gap: 32px 100px")
        .margin(.top, 80)
    }

    var seeMoreButton: some HTML {
//        Section {
            CTAButton("See more", target: "", style: .secondary)
                .frame(maxWidth: 250)
                .margin(.top, 32)
//        }
        .style("margin-left: auto")
        .style("margin-right: auto")
    }

    var coversCarousel: some HTML {
        CoversCarousel(covers: covers)
    }
    var projects: [Content] {
        let projectsContents = content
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

    var covers: [Content] {
        content
            .typed("book-covers")
            .sorted {
                $0.index < $1.index
            }
    }

    var expertise: [String] {
        [
            "web design",
            "UI/UX",
            "mobile design",
            "graphic design",
            "typography",
            "branding",
            "illustration"
        ]
    }
}
