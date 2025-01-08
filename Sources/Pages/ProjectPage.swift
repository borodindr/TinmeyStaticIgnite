//
//  File.swift
//  IgniteStarter
//
//  Created by Dmitry Borodin on 1/6/25.
//

import Ignite

struct ProjectPage: HTML {
    var page: Page
    
    var body: some HTML {
        gradientContainer {
            Group {
                Text(page.title)
                    .margin(.bottom, 48)
                    .font(.title1)
                Text(page.description)
                    .font(.bodyExtraLarge)
            }
            .horizontalAlignment(.center)
            .padding(.vertical, 120)
        }
        .margin(.bottom, 80)
        Group(page.body)
            .frame(maxWidth: 900)
    }

    func gradientContainer(content: () -> some HTML) -> some HTML {
        Group {
            content()
                .class("container")
        }
        .gradientBackground(
            .linear(colors: [.peach, .sky, .olive], startPoint: .top, endPoint: .center)
        )
//        .padding(.top, 80)
    }
}
