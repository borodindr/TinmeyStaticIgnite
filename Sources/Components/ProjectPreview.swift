//
//  ProjectPreview.swift
//  IgniteStarter
//
//  Created by Dmitry Borodin on 11/26/24.
//

import Foundation
import Ignite

struct ProjectPreview: HTML {
    var article: Article
    
    init(article: Article) {
        self.article = article
    }
    
    var body: some HTML {
        Link(target: article.path) {
            if let image = article.image {
                Image(image, description: "\(article.title) project image")
                    .resizable()
                    .cornerRadius(16)
                    .margin(.bottom, 16)
            }
            
            if let tags = article.tags {
                Span(tags.joined(separator: ", "))
                    .font(.title5)
                    .margin(.bottom, 16)
                    .padding(0)
            }
            
            Span(article.year)
                .font(.title5)
                .foregroundStyle(.olive)
                .margin(.bottom, 4)
            
            Span(article.displayTitle)
                .font(.title3)
                .margin(.bottom, 4)
            
            Span(article.metadata["description"] as! String)
                .margin(.bottom, 16)
            
            Span("SEE PROJECT")
                .font(.callToActionButton)
                .margin(.bottom, 16)
                .style(.borderBottom, "2px solid \(Color.olive.description)")
                .class("project-preview-cta")
        }
        .class("project-preview")
        .style(.flexGrow, "1")
        .style(.flexShrink, "0")
        .style(.flexBasis, "40%")
        .horizontalAlignment(.leading)
        .style(.display, "flex")
        .style(.flexDirection, "column")
        .style(.justifyContent, "top")
        .style(.alignItems, "flex-start")
    }
}
