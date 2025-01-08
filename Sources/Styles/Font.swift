import Ignite

@MainActor
protocol FontDecoration: HTML {
    func fontWeight(_ newWeight: Font.Weight) -> Self
}

extension FontDecoration {
    func font(_ customFont: FontStyle) -> Self {
        self
            .fontSize(customFont.size)
            .fontStyle(customFont.style)
            .fontWeight(customFont.weight)
            .fontHeight(customFont.height)
            .fontTextTransform(customFont.transform)
    }
    
    func fontSize(_ size: String) -> Self {
        style("font-size: \(size)")
    }
    
    func fontStyle(_ newStyle: FontStyle.Style) -> Self {
        style("font-style: \(newStyle.value)")
    }
    
    func fontHeight(_ newHeight: String) -> Self {
        style("line-height: \(newHeight)")
    }
    
    func fontTextTransform(_ newTransform: FontStyle.TextTransform) -> Self {
        style("text-transform: \(newTransform.value)")
    }
}

extension Text: FontDecoration {
    func fontWeight(_ newWeight: Font.Weight) -> Self {
        style("font-weight: \(newWeight.rawValue)")
    }
}

extension Link: FontDecoration {
    func fontWeight(_ newWeight: Font.Weight) -> Self {
        style("font-weight: \(newWeight.rawValue)")
    }
}

extension HTML {
    func customBorder(width: Int, color: Color?) -> Self {
        style("border: \(width)px solid \(color?.description ?? "transparent")")
    }
}

struct FontStyle {
    var size: String
    var style: Style
    var weight: Font.Weight
    var height: String
    var transform: TextTransform
    
    init(
        size: String = "1rem",
        style: Style = .normal,
        weight: Font.Weight = .regular,
        height: String = "1.2rem",
        transform: TextTransform = .none
    ) {
        self.size = size
        self.style = style
        self.weight = weight
        self.height = height
        self.transform = transform
    }
    
    init(
        size: Int,
        style: Style = .normal,
        weight: Font.Weight = .regular,
        height: Int? = nil,
        transform: TextTransform = .none
    ) {
        self.size = "\(size)px"
        self.style = style
        self.weight = weight
        self.height = if let height {
            "\(height)px"
        } else {
            "normal"
        }
        self.transform = transform
    }
}

extension FontStyle {
    enum Style {
        case normal, italic, oblique(angle: Int?)
        
        static var oblique: Self {
            .oblique(angle: nil)
        }

        var value: String {
            switch self {
            case .normal:
                "normal"
            case .italic: 
                "italic"
            case .oblique(angle: let angle):
                if let angle {
                    "oblique \(angle)deg"
                } else {
                    "oblique"
                }
            }
        }
    }

    enum TextTransform {
        case none, capitalize, uppercase, lowercase, fullWidth, fullSizeKana, mathAuto
        
        var value: String {
            switch self {
            case .none:
                "none"
            case .capitalize:
                "capitalize"
            case .uppercase:
                "uppercase"
            case .lowercase:
                "lowercase"
            case .fullWidth:
                "full-width"
            case .fullSizeKana:
                "full-size-kana"
            case .mathAuto:
                "math-auto"
            }
        }
    }
}

extension FontStyle {
    static var navigationButton: Self {
        FontStyle(size: 16, weight: .heavy)
    }

    static var callToActionButton: Self {
        FontStyle(size: 18, weight: .semibold, transform: .uppercase)
    }
    
    static var bodyMedium: Self {
        FontStyle(size: 20, height: 26)
    }
    
    static var bodyLarge: Self {
        FontStyle(size: 24, height: 32)
    }
    
    static var bodyExtraLarge: Self {
        FontStyle(size: 32, height: 46)
    }
}
