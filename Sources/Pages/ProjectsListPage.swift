//
//  ProjectsPage.swift
//  IgniteStarter
//
//  Created by Dmitry Borodin on 12/19/24.
//

import Ignite

struct ProjectsListPage: StaticPage, HTML {
    @Environment(\.site) private var site
    
    var title = "Projects"
    var path = "/projects"
    var description: String {
        "Dive into my portfolio, featuring innovative UX design projects across web, mobile, and more. Discover how I bring ideas to life through research-driven, user-focused design."
    }
    var image: URL? {
        site.url.appending(path: "/images/about/about.jpg")
    }
    
    var body: some HTML {
        ProjectsList(style: .worksPage)
    }
}
