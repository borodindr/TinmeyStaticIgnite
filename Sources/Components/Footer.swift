//
//  Footer.swift
//  IgniteStarter
//
//  Created by Dmitry Borodin on 1/6/25.
//

import Ignite

struct Footer: HTML {
    var body: some HTML {
        Section {
            Text("Designed with care by me.")
                .margin(.bottom, 0)
            Text {
                "And brought to life by "
                Link("Dmitry Borodin", target: "https://www.dmitry-borodin.com")
                    .role(.dark)
                    .target(.blank)
                "."
            }
            Text {
                "Let’s connect: "
                Link("LinkedIn", target: "https://www.linkedin.com/in/katyatinmey/")
                    .role(.dark)
                    .target(.blank)
                " | "
                Link.email
                    .role(.dark)
            }
            .font(.title5)
        }
        .horizontalAlignment(.center)
        .margin(.vertical, 40)
        .class("footer")

        Section {}
            .frame(height: 24)
            .gradientBackground(
                .linear(colors: [.peach, .sky, .olive], startPoint: .leading, endPoint: .trailing)
            )
    }
}
