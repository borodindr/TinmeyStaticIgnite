//
//  File.swift
//  IgniteStarter
//
//  Created by Dmitry Borodin on 1/7/25.
//

import Ignite

struct CoversCarousel: HTML {
    var covers: [Content]
    var id = UUID().uuidString.truncatedHash
    private let carouselID = "carousel\(UUID().uuidString.truncatedHash)"
    
    init(covers: [Content]) {
        self.covers = covers.sorted { lhs, rhs in
            lhs.index < rhs.index
        }
    }

    var body: some HTML {
        Section {
            Section {
                Section {
                    Section {
                        ForEach(covers) { cover in
                            coverCard(cover: cover)
                        }
                    }
                    .class("f-carousel__track")
                }
                .class("f-carousel__viewport", "is-draggable")
            }
            .class("f-carousel")
            .id("myCarousel")
            
            carouselScript
            fancyboxScript
        }
        .style("margin-top: var(--carousel-top-margin)")
        .margin(.bottom, 100)
        .class("carousel-container")
    }
    
    func coverCard(cover: Content) -> some HTML {
        Section {
            Section {
                Link(target: cover.image ?? "") {
                    Image(cover.image ?? "", description: "")
                        .resizable()
                        .margin(.bottom, 16)
                        .class("carousel-image")
                }
                .customAttribute(name: "data-fancybox", value: "gallery")
                .customAttribute(name: "data-caption", value: dataCaption(for: cover))
                
                Section {
                    Text(cover.tags.joined(separator: ", "))
                        .font(.title5)
                        .margin(.bottom, 16)
                    
                    Text("\(cover.year). \(cover.genre)")
                        .font(.title5)
                        .foregroundStyle(.olive)
                        .margin(.bottom, 4)

                    Text(cover.title)
                        .font(.title3)
                        .margin(.bottom, 4)
                    
                    Text("By \(cover.author)")
                }
                .horizontalAlignment(.leading)
            }
            .frame(maxWidth: 350)
        }
        .class("f-carousel__slide")
    }

    func dataCaption(for cover: Content) -> String {
        "\(cover.title) by \(cover.author) (\(cover.year))"
    }
    
    var carouselScript: some HTML {
        Script(code: """
        const container = document.getElementById("myCarousel");
        const options = {
            Autoplay: {
                timeout: 3000,
                showProgress: false
            },
            infinite: true,
            center: true,
            fill: false,
            preload: 3,
            slidesPerPage: 1
        };
        new Carousel(container, options, { Autoplay });
        """)
    }
    
    var fancyboxScript: some HTML {
        Script(code: """
        Fancybox.bind('[data-fancybox="gallery"]', {
          
        });
        """)
    }
}
