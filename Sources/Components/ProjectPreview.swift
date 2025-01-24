//
//  ProjectPreview.swift
//  IgniteStarter
//
//  Created by Dmitry Borodin on 11/26/24.
//

import Foundation
import Ignite

struct ProjectPreview: HTML, BlockHTML {
    var content: Content
    
    var columnWidth: ColumnWidth = .automatic
    
    init(content: Content) {
        self.content = content
    }
    
    var body: some HTML {
        Link(target: content.path) {
            if let image = content.image {
                Image(image, description: "\(content.title) project image")
                    .resizable()
                    .cornerRadius(16)
                    .margin(.bottom, 16)
            }
            
            Text(content.tags.joined(separator: ", "))
                .font(.title5)
                .margin(.bottom, 16)
                .padding(0)
            
            Text(content.year)
                .font(.title5)
                .foregroundStyle(.olive)
                .margin(.bottom, 4)
            
            Text(content.displayTitle)
                .font(.title3)
                .margin(.bottom, 4)
            
            Text(content.metadata["description"] as! String)
                .margin(.bottom, 16)
            
            Text("SEE PROJECT")
                .font(.callToActionButton)
                .margin(.bottom, 16)
                .style("border-bottom: 2px solid \(Color.olive.description)")
                .class("project-preview-cta")
        }
        .class("project-preview")
        .style("flex-grow: 1")
        .style("flex-shrink: 0")
        .style("flex-basis: 40%")
        .horizontalAlignment(.leading)
        .style("display: flex")
        .style("flex-direction: column")
        .style("justify-content: center")
        .style("align-items: flex-start")
    }
}
