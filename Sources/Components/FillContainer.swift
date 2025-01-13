//
//  File.swift
//  IgniteStarter
//
//  Created by Dmitry Borodin on 1/9/25.
//

import Ignite

struct FillContainer<Content: HTML>: HTML {
    let content: Content
    
    init(content: () -> Content) {
        self.content = content()
    }
    
    var body: some HTML {
        Section {
            content
                .class("container")
        }
//        .padding(.top, 80)
//        .padding(.bottom, 100)
        .background(.olive)
    }
}
