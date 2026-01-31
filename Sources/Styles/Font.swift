import Ignite

extension InlineElement {
    func font(_ customFont: FontStyle) -> some InlineElement {
        self
            .style(.fontSize, customFont.size)
            .style(.fontStyle, customFont.style.value)
            .fontWeight(customFont.weight)
            .style(.lineHeight, customFont.height)
            .style(.textTransform, customFont.transform.value)
    }
}

extension HTML {
    func font(_ customFont: FontStyle) -> some HTML {
        self
            .style(.fontSize, customFont.size)
            .style(.fontStyle, customFont.style.value)
            .fontWeight(customFont.weight)
            .style(.lineHeight, customFont.height)
            .style(.textTransform, customFont.transform.value)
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
    
    static var bodySmall: Self {
        FontStyle(size: 18, height: 30)
    }
    
    static var bodyMedium: Self {
        FontStyle(size: 22, height: 34)
    }
    
    static var bodyLarge: Self {
        FontStyle(size: 28, height: 40)
    }
    
    static var bodyExtraLarge: Self {
        FontStyle(size: 32, height: 46)
    }
}
