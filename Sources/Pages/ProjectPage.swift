//
//  ProjectLayout.swift
//  IgniteStarter
//
//  Created by Dmitry Borodin on 1/15/25.
//

import Ignite

struct ProjectPage: ArticlePage {
    var body: some HTML {
        if article.isFeatured {
            recentProjectLayout
        } else {
            defaultProjectLayout
        }
    }

    var defaultProjectLayout: some HTML {
        Section {
            GradientContainer {
                Section {
                    Text(article.displayTitle)
                        .margin(.bottom, 48)
                        .font(.title1)
                    Text(article.projectSubtitle)
                        .font(.bodyLarge)
                }
                .horizontalAlignment(.center)
                .padding(.vertical, 120)
            }
            .margin(.bottom, 40)

            projectBodyContent
        }
    }

    var recentProjectLayout: some HTML {
        Section {
            GradientContainer {
                Section {
                    if let image = article.headerImagePath ?? article.image?.description {
                        Section {
                            VStack(alignment: .leading, spacing: 24) {
                                featuredProjectTags

                                VStack(alignment: .leading, spacing: 4) {
                                    Text(article.year)
                                        .font(.title5)
                                        .foregroundStyle(.olive)
                                        .class("recent-project-year")

                                    Text(article.title)
                                        .font(.title2)
                                        .class("recent-project-title")

                                    if article.projectDescription != article.title && !article.projectDescription.isEmpty {
                                        Text(article.projectDescription)
                                            .font(.bodyLarge)
                                            .class("recent-project-description")
                                    }

                                    if !article.projectSubtitle.isEmpty {
                                        Text(article.projectSubtitle)
                                            .font(.bodyMedium)
                                            .class("recent-project-subtitle")
                                    }
                                }

                                if !article.impactTitle.isEmpty || !article.impactValue.isEmpty {
                                    VStack(alignment: .leading, spacing: 4) {
                                        if !article.impactTitle.isEmpty {
                                            Text(article.impactTitle)
                                                .font(.title5)
                                                .class("recent-project-impact-title")
                                        }

                                        if !article.impactValue.isEmpty {
                                            Text(article.impactValue)
                                                .font(.bodySmall)
                                                .class("recent-project-impact-value")
                                        }
                                    }
                                    .class("recent-project-impact")
                                }
                            }
                            .class("recent-project-copy")

                            Image(image, description: "\(article.displayTitle) project image")
                                .resizable()
                                .class("recent-project-hero-image")
                        }
                        .class("recent-project-hero")
                    }
                }
                .padding(.top, 56)
                .padding(.bottom, 80)
            }
            .margin(.bottom, 40)

            projectBodyContent
        }
    }

    var projectBodyContent: some HTML {
        Section {
            projectBodyInnerContent
        }
        .class("container")
        .class("project-content")
        .frame(maxWidth: 700)
        .padding(.horizontal, 20)
        .margin(.bottom, 80)
    }

    var projectBodyInnerContent: some HTML {
        Group {
            Text(article.text)

            addFancyboxScript
            fancyboxScript
        }
    }

    var featuredProjectTags: some HTML {
        Section {
            ForEach(article.tags ?? []) {
                Span($0)
                    .class("featured-project-tag")
            }
        }
        .class("featured-project-tags")
    }

    // Wraps each 'img' in 'a' and adds to link following:
    //  - 'href' same as image's 'src'
    //  - 'data-fancybox' attribute with 'gallery' value
    var addFancyboxScript: some HTML {
        Script(code: """
        const images = document.querySelectorAll('.project-content img');

        images.forEach(img => {
            if (img.parentElement?.tagName === 'A' && img.parentElement.hasAttribute('data-fancybox')) {
                return;
            }

            const link = document.createElement('a');

            link.setAttribute('href', img.src);
            link.setAttribute('data-caption', img.alt);
            link.setAttribute('data-fancybox', 'gallery');

            img.parentNode.insertBefore(link, img);
            link.appendChild(img);
        });
        """)
    }
    
    var fancyboxScript: some HTML {
        Script(code: """
        Fancybox.bind('[data-fancybox="gallery"]', {
          
        });
        """)
    }
}
