//
//  Footer.swift
//  IgniteStarter
//
//  Created by Dmitry Borodin on 1/6/25.
//

import Ignite

struct Footer: HTML {
    var body: some HTML {
        Group {
            Text("Designed with care by me.")
                .margin(.bottom, 0)
            Text {
                "And brought to life by "
                Link("Dmitry Borodin", target: URL(static: "https://www.dmitry-borodin.com"))
                "."
            }
            Text {
                "Let’s connect: "
                Link("LinkedIn", target: URL(static: "https://www.dmitry-borodin.com"))
                " | "
                Link("Email", target: URL(static: "https://www.dmitry-borodin.com"))
            }
            .font(.title5)
        }
        .horizontalAlignment(.center)
        .margin(.vertical, 40)
        .class("footer")
        Group {}
            .frame(height: 24)
            .gradientBackground(
                .linear(colors: [.peach, .sky, .olive], startPoint: .leading, endPoint: .trailing)
            )
    }
}
