//
//  ProjectsPage.swift
//  IgniteStarter
//
//  Created by Dmitry Borodin on 12/19/24.
//

import Ignite

struct ProjectsPage: StaticLayout, HTML {
    var title = "Projects"
    var path = "/projects"
    var description: String {
        "This is Projects page"
    }
    
    var body: some HTML {
        ProjectsList()
    }
}
