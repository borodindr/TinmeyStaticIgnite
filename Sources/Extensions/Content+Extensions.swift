//
//  Content+Extensions.swift
//  IgniteStarter
//
//  Created by Dmitry Borodin on 1/6/25.
//

import Ignite

extension Content {
    var index: Int {
        guard let indexString = metadata["index"] as? String else { return 0 }
        return Int(indexString) ?? 0
    }

    var displayTitle: String {
        metadata["displayTitle"] as? String ?? title
    }

    var year: String {
        metadata["year"] as! String
    }

    var genre: String {
        metadata["genre"] as! String
    }
    
    var author: String {
        metadata["author"] as! String
    }
}
