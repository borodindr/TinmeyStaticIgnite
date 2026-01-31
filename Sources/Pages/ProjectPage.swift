//
//  ProjectLayout.swift
//  IgniteStarter
//
//  Created by Dmitry Borodin on 1/15/25.
//

import Ignite

struct ProjectPage: ArticlePage {
    var description: String {
        article.metadata["subtitle"] as? String ?? ""
    }
    
    var body: some HTML {
        GradientContainer {
            Section {
                Text(article.displayTitle)
                    .margin(.bottom, 48)
                    .font(.title1)
                Text(description)
                    .font(.bodyExtraLarge)
            }
            .horizontalAlignment(.center)
            .padding(.vertical, 120)
        }
        .margin(.bottom, 40)
        Section {
            Text(article.text)
            
            addFancyboxScript
            fancyboxScript
        }
        .class("container")
        .class("project-content")
        .frame(maxWidth: 900)
        .padding(.horizontal, 20)
        .margin(.bottom, 80)
    }

    func gradientContainer(content: () -> some HTML) -> some HTML {
        Section {
            content()
                .class("container")
        }
        .gradientBackground(
            .linear(colors: [.peach, .sky, .olive], startPoint: .top, endPoint: .center)
        )
    }

    // Wraps each 'img' in 'a' and adds to link following:
    //  - 'href' same as image's 'src'
    //  - 'data-fancybox' attribute with 'gallery' value
    var addFancyboxScript: some HTML {
        Script(code: """
        const images = document.querySelectorAll('img');

        images.forEach(img => {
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
