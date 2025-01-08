//
//  ProjectLayout.swift
//  IgniteStarter
//
//  Created by Dmitry Borodin on 11/27/24.
//

import Foundation
import Ignite

struct ProjectLayout: ContentLayout {
    var body: some HTML {
        Group {
            Text(content.body)
        }
        .frame(maxWidth: 900)
    }
}
