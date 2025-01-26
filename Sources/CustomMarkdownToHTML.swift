//
//  CustomMarkdownToHTML.swift
//  TinmeyStaticIgnite
//
//  Created by Dmitry Borodin on 1/20/25.
//

import Ignite
import Markdown

struct CustomMarkdownToHTML: MarkdownRenderer, MarkupVisitor {
    var renderer: MarkdownToHTML
    
    var title: String {
        renderer.title
    }
    
    var description: String {
        renderer.description
    }
    
    var body: String {
        renderer.body
    }
    
    var removeTitleFromBody: Bool {
        renderer.removeTitleFromBody
    }
    
    var metadata: [String : String] {
        renderer.metadata
    }
    
    init(markdown: String, removeTitleFromBody: Bool) {
        self.renderer = MarkdownToHTML(markdown: markdown, removeTitleFromBody: removeTitleFromBody)
        self.renderer.description = ""
    }
    
    init(url: URL, removeTitleFromBody: Bool) throws {
        self.renderer = try MarkdownToHTML(url: url, removeTitleFromBody: removeTitleFromBody)
        self.renderer.description = ""
    }
    
    mutating func defaultVisit(_ markup: any Markdown.Markup) -> MarkdownToHTML.Result {
        renderer.defaultVisit(markup)
    }
}
