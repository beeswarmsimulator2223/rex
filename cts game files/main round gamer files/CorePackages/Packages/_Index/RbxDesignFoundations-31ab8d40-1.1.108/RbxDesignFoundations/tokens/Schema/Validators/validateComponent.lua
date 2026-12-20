-- Script path: game:GetService("CorePackages").Packages._Index["RbxDesignFoundations-31ab8d40-1.1.108"].RbxDesignFoundations.tokens.Schema.Validators.validateComponent
-- Decompile time: 16.87 ms

return function(a1) -- Line: 1
    return {
        VerticalTile = a1.strictInterface({
            Base = a1.strictInterface({
                Container = a1.strictInterface({
                    Background = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    BorderWidth = a1.number,
                    BorderColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    DropShadow = a1.strictInterface({
                        X = a1.number,
                        Y = a1.number,
                        Blur = a1.number,
                        Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    }),
                    BorderRadius = a1.strictInterface({
                        LeadingTop = a1.number,
                        TrailingTop = a1.number,
                        TrailingBottom = a1.number,
                        LeadingBottom = a1.number,
                    }),
                }),
                ContentTop = a1.strictInterface({
                    Spacing = a1.strictInterface({
                        Top = a1.number,
                        Trailing = a1.number,
                        Bottom = a1.number,
                        Leading = a1.number,
                    }),
                }),
                ContentBottom = a1.strictInterface({
                    Spacing = a1.strictInterface({
                        Top = a1.number,
                        Trailing = a1.number,
                        Bottom = a1.number,
                        Leading = a1.number,
                    }),
                }),
            }),
        }),
        PlayerTileSmall = a1.strictInterface({
            Base = a1.strictInterface({
                Container = a1.strictInterface({
                    Gap = a1.number,
                    Spacing = a1.strictInterface({
                        Top = a1.number,
                        Trailing = a1.number,
                        Bottom = a1.number,
                        Leading = a1.number,
                    }),
                }),
                Image = a1.strictInterface({
                    Size = a1.number,
                    BackgroundColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    BorderColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    BorderRadius = a1.number,
                    BorderWidth = a1.number,
                }),
                Status = a1.strictInterface({
                    Size = a1.number,
                    BackgroundColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    BorderColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    BorderWidth = a1.number,
                }),
                Content = a1.strictInterface({
                    Gap = a1.number,
                    Typography = a1.strictInterface({
                        Font = a1.enum(Enum.Font),
                        FontSize = a1.number,
                        LineHeight = a1.number,
                        LetterSpacing = a1.number,
                    }),
                    ContentColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                Icon = a1.strictInterface({Size = a1.number}),
                Presence = a1.strictInterface({
                    ContentColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
            }),
        }),
        Facepile = a1.strictInterface({
            Container = a1.strictInterface({Gap = a1.number}),
            FaceGroup = a1.strictInterface({Gap = a1.number}),
            Face = a1.strictInterface({
                BackgroundColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                BorderWidth = a1.number,
                BorderColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                BorderRadius = a1.number,
                Width = a1.number,
                Height = a1.number,
            }),
            Badge = a1.strictInterface({
                BackgroundColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                BorderWidth = a1.number,
                BorderColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                BorderRadius = a1.number,
                Spacing = a1.number,
                Height = a1.number,
                MinWidth = a1.number,
                ContentColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                Typography = a1.strictInterface({
                    Font = a1.enum(Enum.Font),
                    FontSize = a1.number,
                    LineHeight = a1.number,
                    LetterSpacing = a1.number,
                }),
            }),
            Label = a1.strictInterface({
                ContentColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                Typography = a1.strictInterface({
                    Font = a1.enum(Enum.Font),
                    FontSize = a1.number,
                    LineHeight = a1.number,
                    LetterSpacing = a1.number,
                }),
            }),
        }),
        ControllerBar = a1.strictInterface({
            BackgroundColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
            BorderRadius = a1.strictInterface({
                LeadingTop = a1.number,
                TrailingTop = a1.number,
                TrailingBottom = a1.number,
                LeadingBottom = a1.number,
            }),
            Spacing = a1.strictInterface({
                Top = a1.number,
                Trailing = a1.number,
                Bottom = a1.number,
                Leading = a1.number,
            }),
            Gap = a1.number,
        }),
        ControllerBarShortcut = a1.strictInterface({
            Container = a1.strictInterface({
                Gap = a1.number,
                ContentColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
            }),
            Icon = a1.strictInterface({Size = a1.number}),
            Label = a1.strictInterface({
                Typography = a1.strictInterface({
                    Font = a1.enum(Enum.Font),
                    FontSize = a1.number,
                    LineHeight = a1.number,
                    LetterSpacing = a1.number,
                }),
            }),
        }),
        SelectionCursor = a1.strictInterface({
            BorderWidth = a1.number,
            Offset = a1.number,
            Inset = a1.number,
            Gradient = a1.strictInterface({
                Start = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                End = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
            }),
        }),
        StateLayer = a1.strictInterface({
            Base = a1.strictInterface({BorderWidth = a1.number}),
            Standard = a1.strictInterface({
                Initialize = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                Default = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                Hover = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                Pressed = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                Selected = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                SelectedPressed = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                Disabled = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
            }),
            Lighten = a1.strictInterface({
                Initialize = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                Default = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                Hover = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                Pressed = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                Selected = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                SelectedPressed = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                Disabled = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
            }),
            Inverse = a1.strictInterface({
                Initialize = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                Default = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                Hover = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                Pressed = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                Selected = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                SelectedPressed = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                Disabled = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
            }),
            Darken = a1.strictInterface({
                Initialize = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                Default = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                Hover = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                Pressed = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                Selected = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                SelectedPressed = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                Disabled = a1.strictInterface({
                    Color = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
            }),
        }),
        MenuCell = a1.strictInterface({
            Base = a1.strictInterface({
                Container = a1.strictInterface({
                    Height = a1.number,
                    ContentColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    BackgroundColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    BorderColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    BorderRadius = a1.strictInterface({
                        TopLeading = a1.number,
                        TopTrailing = a1.number,
                        BottomTrailing = a1.number,
                        BottomLeading = a1.number,
                    }),
                    BorderWidth = a1.number,
                    Spacing = a1.strictInterface({
                        Top = a1.number,
                        Trailing = a1.number,
                        Bottom = a1.number,
                        Leading = a1.number,
                    }),
                }),
                IconFrame = a1.strictInterface({Size = a1.number}),
                TextFrame = a1.strictInterface({
                    Spacing = a1.strictInterface({
                        Top = a1.number,
                        Trailing = a1.number,
                        Bottom = a1.number,
                        Leading = a1.number,
                    }),
                }),
                Text = a1.strictInterface({
                    Typography = a1.strictInterface({
                        Font = a1.enum(Enum.Font),
                        FontSize = a1.number,
                        LineHeight = a1.number,
                        LetterSpacing = a1.number,
                    }),
                }),
                CheckFrame = a1.strictInterface({Size = a1.number}),
            }),
            Divider = a1.strictInterface({Container = a1.strictInterface({BorderWidth = a1.number})}),
            Disabled = a1.strictInterface({
                Container = a1.strictInterface({
                    ContentColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
            }),
            HasRoundBottom = a1.strictInterface({
                Container = a1.strictInterface({
                    BorderRadius = a1.strictInterface({BottomTrailing = a1.number, BottomLeading = a1.number}),
                }),
            }),
            HasRoundTop = a1.strictInterface({
                Container = a1.strictInterface({
                    BorderRadius = a1.strictInterface({TopLeading = a1.number, TopTrailing = a1.number}),
                }),
            }),
        }),
        BaseMenu = a1.strictInterface({
            BorderRadius = a1.number,
            BackgroundColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
        }),
        StatGroup = a1.strictInterface({Gap = a1.number}),
        StatItem = a1.strictInterface({
            Container = a1.strictInterface({
                Gap = a1.number,
                ContentColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
            }),
            Icon = a1.strictInterface({Size = a1.number}),
            Label = a1.strictInterface({
                Typography = a1.strictInterface({
                    Font = a1.enum(Enum.Font),
                    FontSize = a1.number,
                    LineHeight = a1.number,
                    LetterSpacing = a1.number,
                }),
            }),
        }),
        MediaTile = a1.strictInterface({
            Container = a1.strictInterface({BorderRadius = a1.number}),
            Icon = a1.strictInterface({Size = a1.number}),
        }),
        StatWidget = a1.strictInterface({
            Container = a1.strictInterface({
                Gap = a1.number,
                ContentColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
            }),
            Icon = a1.strictInterface({Size = a1.number}),
            DataGroup = a1.strictInterface({Gap = a1.number}),
            Data = a1.strictInterface({
                Typography = a1.strictInterface({
                    Font = a1.enum(Enum.Font),
                    FontSize = a1.number,
                    LineHeight = a1.number,
                    LetterSpacing = a1.number,
                }),
            }),
            Label = a1.strictInterface({
                Typography = a1.strictInterface({
                    Font = a1.enum(Enum.Font),
                    FontSize = a1.number,
                    LineHeight = a1.number,
                    LetterSpacing = a1.number,
                }),
            }),
        }),
        RateCount = a1.strictInterface({
            Container = a1.strictInterface({
                Spacing = a1.number,
                Gap = a1.number,
                BorderRadius = a1.number,
                BackgroundColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
            }),
            ButtonGroup = a1.strictInterface({Gap = a1.number}),
        }),
        PlayerCount = a1.strictInterface({
            Container = a1.strictInterface({
                Spacing = a1.number,
                BorderRadius = a1.number,
                BackgroundColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
            }),
        }),
        VerticalScrollView = a1.strictInterface({
            Base = a1.strictInterface({
                Handle = a1.strictInterface({
                    BackgroundColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    ContentColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    BorderRadius = a1.number,
                }),
                Icon = a1.strictInterface({Size = a1.number}),
                Track = a1.strictInterface({
                    Opacity = a1.number,
                    Spacing = a1.strictInterface({Top = a1.number, Bottom = a1.number}),
                }),
            }),
            Compact = a1.strictInterface({
                Handle = a1.strictInterface({Width = a1.number}),
                Track = a1.strictInterface({Width = a1.number}),
            }),
            Wide = a1.strictInterface({
                Handle = a1.strictInterface({Width = a1.number}),
                Track = a1.strictInterface({Width = a1.number}),
            }),
            Gamepad = a1.strictInterface({
                Handle = a1.strictInterface({Width = a1.number}),
                Track = a1.strictInterface({Width = a1.number}),
            }),
        }),
        TextField = a1.strictInterface({
            Base = a1.strictInterface({
                Field = a1.strictInterface({
                    BorderColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    BorderRadius = a1.number,
                    Typography = a1.strictInterface({
                        Font = a1.enum(Enum.Font),
                        FontSize = a1.number,
                        LineHeight = a1.number,
                        LetterSpacing = a1.number,
                    }),
                    Spacing = a1.strictInterface({Leading = a1.number, Trailing = a1.number}),
                    Gap = a1.number,
                    Opacity = a1.number,
                }),
                PlaceholderText = a1.strictInterface({
                    ContentColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                FieldValue = a1.strictInterface({
                    ContentColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
                IconLeading = a1.strictInterface({
                    ContentColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                    Size = a1.number,
                }),
            }),
            Error = a1.strictInterface({
                Field = a1.strictInterface({
                    BorderColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                }),
            }),
            Disabled = a1.strictInterface({Field = a1.strictInterface({Opacity = a1.number})}),
        }),
        InputLabel = a1.strictInterface({
            Base = a1.strictInterface({
                Typography = a1.strictInterface({
                    Font = a1.enum(Enum.Font),
                    FontSize = a1.number,
                    LineHeight = a1.number,
                    LetterSpacing = a1.number,
                }),
                ContentColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                Spacing = a1.strictInterface({Bottom = a1.number}),
                Opacity = a1.number,
            }),
            Disabled = a1.strictInterface({Opacity = a1.number}),
        }),
        HelperText = a1.strictInterface({
            Base = a1.strictInterface({
                Typography = a1.strictInterface({
                    Font = a1.enum(Enum.Font),
                    FontSize = a1.number,
                    LineHeight = a1.number,
                    LetterSpacing = a1.number,
                }),
                ContentColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
                Padding = a1.strictInterface({Top = a1.number}),
                Opacity = a1.number,
            }),
            Error = a1.strictInterface({
                ContentColor = a1.strictInterface({Color3 = a1.Color3, Transparency = a1.number}),
            }),
        }),
    }
end