//
//  File.swift
//  IgniteStarter
//
//  Created by Dmitry Borodin on 12/19/24.
//

import Ignite

struct GradientBackgroundModifier: HTMLModifier {
    private var gradient: Gradient

    init(gradient: Gradient) {
        self.gradient = gradient
    }

    func body(content: some HTML) -> any HTML {
        content.style("background: \(gradient.style)")
    }
    
    /// Custom background styles that involve creating gradients.
    enum Gradient {
        /// A linear gradient between two fixed locations.
        case linear(colors: [Color], startPoint: UnitPoint, endPoint: UnitPoint)
        
        /// A radial gradient, emanating outwards.
        case radial(colors: [Color])
        
        /// The CSS style string for this background effect.
        var style: String {
            switch self {
            case let .linear(colors, startPoint, endPoint):
                let angle = Int(startPoint.degrees(to: endPoint))
                let colorsString = colors.map(\.description).joined(separator: ", ")
                return "linear-gradient(\(angle)deg, \(colorsString))"
            case let .radial(colors):
                let colorsString = colors.map(\.description).joined(separator: ", ")
                return "radial-gradient(\(colorsString))"
            }
        }
    }
}

extension HTML {
    func gradientBackground(_ gradient: GradientBackgroundModifier.Gradient) -> some HTML {
        modifier(GradientBackgroundModifier(gradient: gradient))
    }
}
