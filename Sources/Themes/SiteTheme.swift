//
//  File.swift
//  IgniteStarter
//
//  Created by Dmitry Borodin on 12/19/24.
//

import Ignite

struct SiteTheme: Theme {
    var colorScheme: ColorScheme = .light
    var font: Font = .dmSans
    var xxLargeHeadingSize: LengthUnit = .px(4)
    var syntaxHighlighterTheme: HighlighterTheme { .none }
}

extension Font {
    static var dmSans: Self {
        Font(
            name: "DM Sans",
            weight: .regular,
            sources: dmSansSources
        )
    }

    static var dmSansURL: URL { URL(static: "/fonts/DMSans-VariableFont_opsz,wght.ttf") }

    static var dmSansSources: [FontSource] {
        Weight.allCases.map {
            FontSource(weight: $0, variant: .normal, url: dmSansURL)
        } +
        Weight.allCases.map {
            FontSource(weight: $0, variant: .italic, url: dmSansURL)
        }
    }
}
