//
//  CTAPrimaryLink.swift
//  IgniteStarter
//
//  Created by Dmitry Borodin on 11/26/24.
//

import Foundation
import Ignite

struct CTAButton: HTML, BlockHTML {
    var title: String
    var target: String
    var style: Style = .primary
    var id: String = UUID().uuidString
    var openInNewTab: Bool
    
    var columnWidth: ColumnWidth = .automatic
    
    init(_ title: String, target: String, style: Style = .primary, openInNewTab: Bool = false) {
        self.title = title
        self.target = target
        self.style = style
        self.openInNewTab = openInNewTab
    }
    
    var body: some HTML {
        Link(target: target) {
            Text(title)
                .font(.callToActionButton)
                .foregroundStyle(foregroundColor)
                .padding(.vertical, 20)
                .padding(.horizontal, 64)
                .margin(.bottom, 0)
                .background(backgroundColor)
                .customBorder(width: 2, color: .black)
                .cornerRadius(10)
                .style("transition: border-radius 0.3s ease-out")
                .style("display: flex")
                .style("justify-content: center")
                .style("align-items: center")
                .style("gap: 10px")
                .hoverEffect { element in
                    element
                        .cornerRadius(50)
                        .foregroundStyle(foregroundColor)
                }
        }
        .target(openInNewTab ? .blank : .default)
        .class("cta")
    }

    var foregroundColor: Color {
        switch style {
        case .primary: .white
        case .secondary: .black
        }
    }

    var backgroundColor: String {
        switch style {
        case .primary: Color.black.description
        case .secondary: "transparent"
        }
    }
}

extension CTAButton {
    enum Style {
        case primary, secondary
    }
}
