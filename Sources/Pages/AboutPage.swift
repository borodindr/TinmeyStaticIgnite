//
//  File.swift
//  IgniteStarter
//
//  Created by Dmitry Borodin on 1/9/25.
//

import Ignite

struct AboutPage: StaticPage {
    @Environment(\.site) private var site
    
    var title: String = "About"
    var path: String = "/about"
    var image: URL? {
        site.url.appending(path: "/images/about/about.jpg")
    }
    var description: String {
        "Learn more about me, a UX Designer with a passion for solving complex problems through thoughtful design. Explore my journey, philosophy, and the skills that drive my work."
    }

    var body: some HTML {
        Section {
            Section {
                aboutImage
                aboutMeText
                currentlyText
                selectedExperienceText
                areasText
                educationText
                beyondDesignText
                languagesText
                aboutEndImage
            }
            .class("container")
            .class("main-text")
            .frame(maxWidth: 700)
            .padding(.horizontal, 20)
            .margin(.top, 100)
        }
        .class("about")
    }
    
    var header: some HTML {
        Text("About me")
            .margin(.bottom, 48)
            .font(.title1)
    }
    
    var subtitle: some HTML {
        VStack {
            Text("UX Designer · 10+ years in design")
                .font(.bodyLarge)
            Text("USA · Japan · Russia")
                .font(.bodyLarge)
        }
    }

    var aboutImage: some InlineElement {
        Image("/images/about/about.jpg", description: "Photo of Katya Tinmey")
            .resizable()
            .frame(maxHeight: 390)
            .horizontalAlignment(.center)
            .margin(.bottom, 40)
    }
    
    @HTMLBuilder
    var aboutMeText: some HTML {
        Text(
        """
        ABOUT ME
        """
        )
        .fontWeight(.bold)
        Text(
        """
        I’ve been designing since 2016.
        """
        )
        Text(
        """
        Over the years, I’ve worked across UX, UI, Visual, and Product Design in the US and Russia, with projects ranging from US companies to Japanese corporations. My work has ranged from digital products and e-commerce to global brands and enterprise teams.
        """
        )
        Text(
        """
        Today, I work with Gap Inc. through HCLTech, designing digital experiences across the US Loyalty Program, product testing and experimentation.
        """
        )
        Text(
        """
        I’ve always been curious about people – why we make certain choices, how culture shapes behavior, and what happens when different perspectives meet. That curiosity eventually led me to coaching. Over the past year, I’ve studied professional coaching at Erickson Coaching International, focusing on listening, asking better questions, understanding what drives people, and helping people find their own way forward. I’ve completed the program and am continuing my development through mentorship.
        """
        )
        Text(
        """
        Design is what I do.
        """
        )
        Text(
        """
        People are what I’m curious about.
        """
        )
        .margin(.bottom, 32)
    }
    
    @HTMLBuilder
    var currentlyText: some HTML {
        Text(
        """
        CURRENTLY
        """
        )
        .fontWeight(.bold)
        Text(
        """
        Product Design
        """
        )
        .fontWeight(.bold)
        Text(
        """
        HCLTech × Gap Inc.
        """
        )
        Text(
        """
        US Loyalty · Testing & Experimentation · Gap/Banana Republic Japan
        """
        )
        .margin(.bottom, 32)
    }
    
    @HTMLBuilder
    var selectedExperienceText: some HTML {
        Text(
        """
        SELECTED EXPERIENCE
        """
        )
        .fontWeight(.bold)
        Text(
        """
        HCLTech · Gap Inc. · UPLIFT Desk · Apple
        """
        )
        .fontWeight(.bold)
        Text(
        """
        Toyota · Mitsubishi · Embassy of Japan · Eksmo Publishing
        """
        )
        .margin(.bottom, 32)
    }
    
    @HTMLBuilder
    var areasText: some HTML {
        Text(
        """
        AREAS I WORK ACROSS
        """
        )
        .fontWeight(.bold)
        Text(
        """
        UX · Product · Visual
        """
        )
        .margin(.bottom, 32)
    }
    
    @HTMLBuilder
    var educationText: some HTML {
        Text(
        """
        EDUCATION
        """
        )
        .fontWeight(.bold)
        Text(
        """
        Master’s in Communication Design · 2016–2018
        """
        )
        .margin(.bottom, 32)
    }
    
    @HTMLBuilder
    var beyondDesignText: some HTML {
        Text(
        """
        BEYOND DESIGN
        """
        )
        .fontWeight(.bold)
        Text(
        """
        Human Behavior · Coaching
        """
        )
        Text(
        """
        Erickson Coaching International (2025-2026)
        """
        )
        .margin(.bottom, 32)
    }
    
    @HTMLBuilder
    var languagesText: some HTML {
        Text(
        """
        LANGUAGES
        """
        )
        .fontWeight(.bold)
        Text(
        """
        English · Русский · 日本語 (basic) · Tuvan (understanding)
        """
        )
        .margin(.bottom, 32)
        Text(
        """
        Originally from Siberia, I’m Tuvan by heritage.
        """
        )
        .margin(.bottom, 32)
    }
    
    var aboutEndImage: some InlineElement {
        Image("/images/about/about-end.jpg", description: "Photo of Katya Tinmey")
            .resizable()
            .horizontalAlignment(.center)
    }
}
