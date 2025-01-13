//
//  WorkTool.swift
//  IgniteStarter
//
//  Created by Dmitry Borodin on 11/26/24.
//

import Ignite

struct WorkTools: HTML, BlockHTML {
    var columnWidth: ColumnWidth = .automatic
    
    var body: some HTML {
        Section {
            Text("Tools I use for my daily work")
                .font(.title2)

            Section {
                workTool(.figma)
                workTool(.xd)
                workTool(.illustrator)
                workTool(.photoshop)
                workTool(.inDesign)
                workTool(.proCreate)
            }
            .margin(.top, 24)
            .style("display: flex")
            .style("flex-wrap: wrap")
            .style("flex-direction: row")
            .style("align-items: flex-start")
            .style("gap: 24px")
        }
        .horizontalAlignment(.center)
        .background(.white.opacity(0.4))
        .cornerRadius(25)
        .padding(50)
    }

    func workTool(_ tool: ToolType) -> some HTML {
        Section {
            Section {
                Image(tool.imagePath, description: "\(tool.name) icon")
                    .resizable()
                    .frame(maxWidth: 48, maxHeight: 48)
                Text(tool.name)
                    .font(.title5)
                    .margin(.top, 8)
            }
            .horizontalAlignment(.center)
        }
        .horizontalAlignment(.center)
        .style("display: flex")
        .style("flex-grow: 1")
        .style("flex-shrink: 0")
        .style("flex-direction: column")
        .style("justify-content: center")
        .class("work-tool-item")
        
    }
    
    enum ToolType: CaseIterable {
        case figma, xd, illustrator, photoshop, inDesign, proCreate
        
        var name: String {
            switch self {
            case .figma:
                "Figma"
            case .xd:
                "Adobe XD"
            case .illustrator:
                "Ilustrator"
            case .photoshop:
                "Photoshop"
            case .inDesign:
                "InDesign"
            case .proCreate:
                "ProCreate"
            }
        }
        
        var imagePath: String {
            "/images/tool-logos/" + imageName
        }
        
        private var imageName: String {
            switch self {
            case .figma:
                "figma-logo.png"
            case .xd:
                "xd-logo.png"
            case .illustrator:
                "illustrator-logo.png"
            case .photoshop:
                "photoshop-logo.png"
            case .inDesign:
                "indesign-logo.png"
            case .proCreate:
                "procreate-logo.png"
            }
        }
        
        static var allCases: [ToolType] {
            [.figma, .xd, .illustrator, .photoshop, .inDesign, .proCreate]
        }
    }
}
