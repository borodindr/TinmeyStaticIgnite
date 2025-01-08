//
//  File.swift
//  IgniteStarter
//
//  Created by Dmitry Borodin on 12/19/24.
//

import Ignite

struct SiteTheme: Theme {
    var name: String = "light"
    var font: Font? = .dmSans
    var xxLargeHeadingSize: (any LengthUnit)? = 4
}

extension Font {
    static var dmSans: Self {
        Font(name: "DM Sans", source: "https://fonts.googleapis.com/css2?family=DM+Sans:ital,opsz,wght@0,9..40,100..1000;1,9..40,100..1000&display=swap")
    }
}
