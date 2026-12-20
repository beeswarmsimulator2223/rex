-- Script path: game:GetService("CorePackages").Packages._Index["RbxDesignFoundations-31ab8d40-1.1.108"].RbxDesignFoundations.tokens.Schema.Validators.validateSemantic
-- Decompile time: 9.34 ms

return function(a1) -- Line: 1
    return {
        Typography = a1.strictInterface({
            Title = a1.strictInterface({
                Font = a1.enum(Enum.Font),
                FontSize = a1.number,
                LineHeight = a1.number,
                LetterSpacing = a1.number,
            }),
            Header = a1.strictInterface({
                Font = a1.enum(Enum.Font),
                FontSize = a1.number,
                LineHeight = a1.number,
                LetterSpacing = a1.number,
            }),
            Subheader = a1.strictInterface({
                Font = a1.enum(Enum.Font),
                FontSize = a1.number,
                LineHeight = a1.number,
                LetterSpacing = a1.number,
            }),
            Body = a1.strictInterface({
                Font = a1.enum(Enum.Font),
                FontSize = a1.number,
                LineHeight = a1.number,
                LetterSpacing = a1.number,
            }),
            CaptionHeader = a1.strictInterface({
                Font = a1.enum(Enum.Font),
                FontSize = a1.number,
                LineHeight = a1.number,
                LetterSpacing = a1.number,
            }),
            CaptionBody = a1.strictInterface({
                Font = a1.enum(Enum.Font),
                FontSize = a1.number,
                LineHeight = a1.number,
                LetterSpacing = a1.number,
            }),
            Footer = a1.strictInterface({
                Font = a1.enum(Enum.Font),
                FontSize = a1.number,
                LineHeight = a1.number,
                LetterSpacing = a1.number,
            }),
        }),
        Color = a1.strictInterface({
            Background = a1.strictInterface({
                Default = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                Contrast = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                Muted = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                OnHover = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                OnPress = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
            }),
            BackgroundUi = a1.strictInterface({
                Default = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                Contrast = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
            }),
            Ui = a1.strictInterface({
                Default = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                Muted = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                Emphasis = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
            }),
            Text = a1.strictInterface({
                Default = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                Muted = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                Emphasis = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                Link = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                Inverse = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
            }),
            Icon = a1.strictInterface({
                Default = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                Emphasis = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                OnHover = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
            }),
            Action = a1.strictInterface({
                Primary = a1.strictInterface({
                    Background = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    Border = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    Content = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                PrimaryBrand = a1.strictInterface({
                    Background = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    Border = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    Content = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                Secondary = a1.strictInterface({
                    Background = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    Border = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    Content = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                Alert = a1.strictInterface({
                    Background = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    Border = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    Content = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                Subtle = a1.strictInterface({
                    Background = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    Border = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    Content = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
            }),
            State = a1.strictInterface({
                Standard = a1.strictInterface({
                    Default = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    Hover = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    Pressed = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                Lighten = a1.strictInterface({
                    Default = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    Hover = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    Pressed = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                Inverse = a1.strictInterface({
                    Default = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    Hover = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    Pressed = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                Darken = a1.strictInterface({
                    Default = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    Hover = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    Pressed = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
            }),
            Focus = a1.strictInterface({
                Start = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                End = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                Gradient = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
            }),
            Common = a1.strictInterface({
                Divider = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                Overlay = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                DropShadow = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                NavigationBar = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                Badge = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                BadgeContent = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                Placeholder = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                Online = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                Offline = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                Alert = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                Success = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
            }),
        }),
        Radius = a1.strictInterface({
            None = a1.number,
            Small = a1.number,
            Medium = a1.number,
            Large = a1.number,
            XLarge = a1.number,
            Circle = a1.number,
        }),
        Icon = a1.strictInterface({
            Size = a1.strictInterface({
                Small = a1.number,
                Medium = a1.number,
                Large = a1.number,
                XLarge = a1.number,
                XxLarge = a1.number,
            }),
        }),
        Stroke = a1.strictInterface({Input = a1.number, Focus = a1.number}),
        Offset = a1.strictInterface({Focus = a1.strictInterface({Standard = a1.number, Inset = a1.number})}),
        Opacity = a1.strictInterface({
            State = a1.strictInterface({
                Lighten = a1.strictInterface({Hover = a1.number, Pressed = a1.number}),
                Darken = a1.strictInterface({Hover = a1.number, Pressed = a1.number}),
            }),
        }),
    }
end