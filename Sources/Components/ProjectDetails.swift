//
//  File.swift
//  IgniteStarter
//
//  Created by Dmitry Borodin on 1/6/25.
//

import Ignite

struct ProjectDetails: HTML {
    var content: Content
//    @Environment(\.content) var content
//    var page: Page
    var description: String {
//        let content = content.all.first {
//            page.url.absoluteString.contains($0.path)
//        }
        return content.metadata["subtitle"] as? String ?? ""
    }
    
    var body: some HTML {
        GradientContainer {
            Section {
                Text(content.title)
                    .margin(.bottom, 48)
                    .font(.title1)
                Text(description)
                    .font(.bodyExtraLarge)
            }
            .horizontalAlignment(.center)
            .padding(.vertical, 120)
        }
        .margin(.bottom, 40)
        Section(content.body)
            .frame(maxWidth: 900)
            .padding(.horizontal, 20)
            .margin(.bottom, 80)
            .class("container")
            .class("project-content")
    }

    func gradientContainer(content: () -> some HTML) -> some HTML {
        Section {
            content()
                .class("container")
        }
        .gradientBackground(
            .linear(colors: [.peach, .sky, .olive], startPoint: .top, endPoint: .center)
        )
    }
}
