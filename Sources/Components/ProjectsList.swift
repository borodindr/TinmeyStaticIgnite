//
//  ProjectsList.swift
//  IgniteStarter
//
//  Created by Dmitry Borodin on 11/27/24.
//

import Ignite

struct ProjectsList: HTML {
    @Environment(\.articles) var articles
    var style: Style

    init(style: Style = .worksPage) {
        self.style = style
    }

    var body: some HTML {
        Section {
            Section {
                VStack(spacing: 80) {
                    VStack(spacing: 40) {
                        VStack(spacing: 20) {
                            titleText
                                .margin(.vertical, 24)

                            subtitleText
                        }

                        if style == .home {
                            ctaButton
                        }

                        recentSection

                        historySection
                    }
                    .style(.width, "100%")

                    VStack(spacing: 40) {
                        Text("WHERE IT STARTED")
                            .font(.title1)
                        VStack {
                            Text("Before UX, there was visual design.")
                            Text("My background in communication and visual design still shapes how I approach digital products today.")
                        }
                        .style(.marginLeft, "auto")
                        .style(.marginRight, "auto")
                        .frame(maxWidth: 900)
                        .font(.bodySmall)
                    }
                    .style(.width, "100%")
                }
                .style(.width, "100%")
            }
            .horizontalAlignment(.center)
            .margin(.top, 80)
            .class("container")

            CoversCarousel()
        }
    }

    var titleText: some HTML {
        Text("WORK")
            .font(.title1)
    }

    var subtitleText: some HTML {
        Text("Selected work across UX, Product, and Visual Design.")
            .font(.bodyMedium)
            .style(.marginLeft, "auto")
            .style(.marginRight, "auto")
            .frame(maxWidth: 900)
    }

    var ctaButton: some HTML {
        CTAButton("See all", target: ProjectsListPage().path)
            .style(.display, "flex")
            .style(.flexDirection, "column")
            .style(.alignItems, "center")
    }

    var recentSection: some HTML {
        featuredProjectPreview
            .class("works-subsection")
            .class("recent-subsection")
            .horizontalAlignment(.leading)
    }

    var historySection: some HTML {
        legacyProjectsList
            .class("works-subsection")
    }

    func subsectionTitle(_ title: String) -> some HTML {
        Text(title)
            .font(.title3)
            .class("works-subsection-title")
    }

    var featuredProjectPreview: some HTML {
        Section {
            if let article = featuredProject, let image = article.image {
                Section {
                    VStack(alignment: .leading, spacing: 16) {
                        featuredProjectTags(article: article)

                        VStack(alignment: .leading, spacing: 4) {
                            Text(article.year)
                                .font(.title5)
                                .foregroundStyle(.olive)
                                .class("featured-project-year")

                            Text(article.previewTitle)
                                .font(.title3)
                                .class("featured-project-title")

                            Text(article.previewDescription)
                                .font(.bodySmall)
                                .class("featured-project-description")
                        }
                        .class("featured-project-copy")

                        if !article.isPreviewOnly {
                            Link(target: article.path) {
                                Span("SEE PROJECT")
                                    .font(.callToActionButton)
                                    .style(.borderBottom, "2px solid \(Color.olive.description)")
                                    .class("featured-project-cta")
                            }
                        }
                    }
                    .class("featured-project-content")

                    if article.isPreviewOnly {
                        Image(image, description: "\(article.displayTitle) project image")
                            .resizable()
                            .class("featured-project-visual")
                    } else {
                        Link(target: article.path) {
                            Image(image, description: "\(article.displayTitle) project image")
                                .resizable()
                                .class("featured-project-visual")
                        }
                    }
                }
                .class("featured-project-card")
            }
        }
    }

    func featuredProjectTags(article: Article) -> some HTML {
        Section {
            ForEach(article.tags ?? []) {
                Span($0)
                    .class("featured-project-tag")
            }
        }
        .class("featured-project-tags")
    }

    var legacyProjectsList: some HTML {
        Section {
            ForEach(historyProjects) {
                ProjectPreview(article: $0)
            }
        }
        .style(.display, "flex")
        .style(.flexWrap, "wrap")
        .style(.flexDirection, "row")
        .style(.gap, "80px 100px")
        .padding(.vertical, 40)
    }

    var featuredProject: Article? {
        projects.first(where: \.isFeatured)
    }

    var projects: [Article] {
        articles
            .typed("projects")
            .sorted {
                $0.index < $1.index
            }
    }

    var historyProjects: [Article] {
        if style == .home {
            Array(projects.filter { !$0.isFeatured }.prefix(2))
        } else {
            projects.filter { !$0.isFeatured }
        }
    }
}

extension ProjectsList {
    enum Style {
        case home
        case worksPage
    }
}
