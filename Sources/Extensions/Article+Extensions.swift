//
//  Content+Extensions.swift
//  IgniteStarter
//
//  Created by Dmitry Borodin on 1/6/25.
//

import Ignite

extension Article {
    var index: Int {
        guard let indexString = metadata["index"] as? String else { return 0 }
        return Int(indexString) ?? 0
    }

    var displayTitle: String {
        metadata["displayTitle"] as? String ?? title
    }

    var previewTitle: String {
        if metadata["previewTitle"] != nil {
            return metadata["previewTitle"] as? String ?? ""
        }

        return displayTitle
    }

    var year: String {
        metadata["year"] as! String
    }

    var projectDescription: String {
        metadata["description"] as? String ?? ""
    }

    var previewDescription: String {
        if metadata["previewDescription"] != nil {
            return metadata["previewDescription"] as? String ?? ""
        }

        return projectDescription
    }

    var projectSubtitle: String {
        metadata["subtitle"] as? String ?? ""
    }

    var previewSubtitle: String {
        if metadata["previewSubtitle"] != nil {
            return metadata["previewSubtitle"] as? String ?? ""
        }

        return projectSubtitle
    }

    var isFeatured: Bool {
        metadata["featured"] as? String == "true"
    }

    var impactTitle: String {
        metadata["impactTitle"] as? String ?? ""
    }

    var impactValue: String {
        metadata["impactValue"] as? String ?? ""
    }

    var headerImagePath: String? {
        metadata["headerImage"] as? String
    }

    var genre: String {
        metadata["genre"] as! String
    }
    
    var author: String {
        metadata["author"] as! String
    }
    
    var isPreviewOnly: Bool {
        metadata["isPreviewOnly"] as? String == "true"
    }
}
