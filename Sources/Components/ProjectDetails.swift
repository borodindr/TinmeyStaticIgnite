//
//  File.swift
//  IgniteStarter
//
//  Created by Dmitry Borodin on 1/6/25.
//

import Ignite

struct ProjectDetails: HTML {
    @Environment(\.allContent) var allContent
    var page: Page
    var description: String {
        let content = allContent.first {
            page.url.absoluteString.contains($0.path)
        }
        return content?.metadata["subtitle"] as! String
    }
    
    var body: some HTML {
        GradientContainer {
            Group {
                Text(page.title)
                    .margin(.bottom, 48)
                    .font(.title1)
                Text(description)
                    .font(.bodyExtraLarge)
            }
            .horizontalAlignment(.center)
            .padding(.vertical, 120)
        }
        .margin(.bottom, 80)
        Group(page.body)
            .frame(maxWidth: 900)
            .padding(.horizontal, 12)
            .class("project-content")
    }

    func gradientContainer(content: () -> some HTML) -> some HTML {
        Group {
            content()
                .class("container")
        }
        .gradientBackground(
            .linear(colors: [.peach, .sky, .olive], startPoint: .top, endPoint: .center)
        )
    }
}
