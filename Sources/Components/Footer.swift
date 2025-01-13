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
            Text(markdown:
                "And brought to life by [Dmitry Borodin](https://www.dmitry-borodin.com)."
            )
            Text(markdown:
                "Let’s connect: [LinkedIn](https://www.linkedin.com/in/katyatinmey/) | [Email](mailto:katya@tinmey.com)"
            )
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
