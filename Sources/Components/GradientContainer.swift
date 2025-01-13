//
//  File.swift
//  IgniteStarter
//
//  Created by Dmitry Borodin on 1/9/25.
//

import Ignite

struct GradientContainer<Content: HTML>: HTML {
    var content: Content
    
    init(content: () -> Content) {
        self.content = content()
    }
    
    var body: some HTML {
        Section {
            content
                .class("container")
        }
        .gradientBackground(
            .linear(colors: [.peach, .sky, .olive], startPoint: .top, endPoint: .center)
        )
        .ignorePageGutters()
    }
}
