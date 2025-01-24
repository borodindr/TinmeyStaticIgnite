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
    
//    mutating func visitBlockQuote(_ blockQuote: Markdown.BlockQuote) -> MarkdownToHTML.Result {
//        renderer.visitBlockQuote(blockQuote)
//    }
//    
//    mutating func visitCodeBlock(_ codeBlock: Markdown.CodeBlock) -> MarkdownToHTML.Result {
//        renderer.visitCodeBlock(codeBlock)
//    }
//    
//    mutating func visitSoftBreak(_ softBreak: Markdown.SoftBreak) -> MarkdownToHTML.Result {
//        renderer.visitSoftBreak(softBreak)
//    }
//    
//    mutating func visitLineBreak(_ lineBreak: Markdown.LineBreak) -> MarkdownToHTML.Result {
//        renderer.visitLineBreak(lineBreak)
//    }
//    
//    mutating func visitEmphasis(_ emphasis: Markdown.Emphasis) -> MarkdownToHTML.Result {
//        renderer.visitEmphasis(emphasis)
//    }
//    
//    mutating func visitHeading(_ heading: Markdown.Heading) -> MarkdownToHTML.Result {
//        renderer.visitHeading(heading)
//    }
//    
//    mutating func visitHTMLBlock(_ html: Markdown.HTMLBlock) -> MarkdownToHTML.Result {
//        renderer.visitHTMLBlock(html)
//    }
//    
//    mutating func visitImage(_ image: Markdown.Image) -> MarkdownToHTML.Result {
//        // >>>>>>
//        renderer.visitImage(image)
//    }
//    
//    mutating func visitInlineCode(_ inlineCode: Markdown.InlineCode) -> MarkdownToHTML.Result {
//        renderer.visitInlineCode(inlineCode)
//    }
//    
//    mutating func visitInlineHTML(_ inlineHTML: Markdown.InlineHTML) -> MarkdownToHTML.Result {
//        renderer.visitInlineHTML(inlineHTML)
//    }
//    
//    mutating func visitLink(_ link: Markdown.Link) -> MarkdownToHTML.Result {
//        renderer.visitLink(link)
//    }
//    
//    mutating func visitListItem(_ listItem: Markdown.ListItem) -> MarkdownToHTML.Result {
//        renderer.visitListItem(listItem)
//    }
//    
//    mutating func visitOrderedList(_ orderedList: Markdown.OrderedList) -> MarkdownToHTML.Result {
//        renderer.visitOrderedList(orderedList)
//    }
//    
//    mutating func visitParagraph(_ paragraph: Markdown.Paragraph) -> MarkdownToHTML.Result {
//        renderer.visitParagraph(paragraph)
//    }
//    
//    mutating func visitStrikethrough(_ strikethrough: Markdown.Strikethrough) -> MarkdownToHTML.Result {
//        renderer.visitStrikethrough(strikethrough)
//    }
//    
//    mutating func visitStrong(_ strong: Markdown.Strong) -> MarkdownToHTML.Result {
//        renderer.visitStrong(strong)
//    }
//    
//    mutating func visitTable(_ table: Markdown.Table) -> MarkdownToHTML.Result {
//        renderer.visitTable(table)
//    }
//    
//    mutating func visitTableHead(_ tableHead: Markdown.Table.Head) -> MarkdownToHTML.Result {
//        renderer.visitTableHead(tableHead)
//    }
//    
//    mutating func visitTableRow(_ tableRow: Markdown.Table.Row) -> MarkdownToHTML.Result {
//        renderer.visitTableRow(tableRow)
//    }
//    
//    mutating func visitText(_ text: Markdown.Text) -> MarkdownToHTML.Result {
//        renderer.visitText(text)
//    }
//    
//    mutating func visitThematicBreak(_ thematicBreak: Markdown.ThematicBreak) -> MarkdownToHTML.Result {
//        renderer.visitThematicBreak(thematicBreak)
//    }
//    
//    mutating func visitUnorderedList(_ unorderedList: Markdown.UnorderedList) -> MarkdownToHTML.Result {
//        renderer.visitUnorderedList(unorderedList)
//    }
}
