-- Script path: game:GetService("CorePackages").Packages._Index["RbxDesignFoundations-31ab8d40-1.1.108"].RbxDesignFoundations.tokens.Common.Builder.Light.Component
-- Decompile time: 8.94 ms

return function(a1) -- Line: 1
    return {
        VerticalTile = {
            Base = {
                Container = {
                    Background = {Transparency = 0, Color3 = Color3.new(1, 1, 1)},
                    BorderWidth = 1 * a1,
                    BorderColor = {Transparency = 0.8, Color3 = Color3.new(0.22353, 0.23137, 0.23922)},
                    DropShadow = {
                        X = 0,
                        Y = 4 * a1,
                        Blur = 8 * a1,
                        Color = {Transparency = 0.7, Color3 = Color3.new(0, 0, 0)},
                    },
                    BorderRadius = {
                        LeadingTop = 8 * a1,
                        TrailingTop = 8 * a1,
                        TrailingBottom = 8 * a1,
                        LeadingBottom = 8 * a1,
                    },
                },
                ContentTop = {Spacing = {Top = 0, Trailing = 0, Bottom = 0, Leading = 0}},
                ContentBottom = {
                    Spacing = {Top = 8 * a1, Trailing = 8 * a1, Bottom = 8 * a1, Leading = 8 * a1},
                },
            },
        },
        PlayerTileSmall = {
            Base = {
                Container = {
                    Gap = 8 * a1,
                    Spacing = {Top = 8 * a1, Trailing = 8 * a1, Bottom = 8 * a1, Leading = 8 * a1},
                },
                Image = {
                    BorderRadius = 9999,
                    Size = 96 * a1,
                    BackgroundColor = {Transparency = 0, Color3 = Color3.new(1, 1, 1)},
                    BorderColor = {Transparency = 0.8, Color3 = Color3.new(0.22353, 0.23137, 0.23922)},
                    BorderWidth = 3 * a1,
                },
                Status = {
                    Size = 16 * a1,
                    BackgroundColor = {Transparency = 0, Color3 = Color3.new(0, 0.70588, 0.42745)},
                    BorderColor = {Transparency = 0, Color3 = Color3.new(0.94902, 0.95686, 0.96078)},
                    BorderWidth = 2.5 * a1,
                },
                Content = {
                    Gap = 2 * a1,
                    Typography = {
                        LineHeight = 1.032,
                        LetterSpacing = 0.01,
                        Font = Enum.Font.BuilderSansMedium,
                        FontSize = 15.12 * a1,
                    },
                    ContentColor = {Transparency = 0, Color3 = Color3.new(0.22353, 0.23137, 0.23922)},
                },
                Icon = {Size = 16 * a1},
                Presence = {
                    ContentColor = {Transparency = 0, Color3 = Color3.new(0.37647, 0.38039, 0.38431)},
                },
            },
        },
        Facepile = {
            Container = {Gap = 4 * a1},
            FaceGroup = {Gap = -6 * a1},
            Face = {
                BorderRadius = 9999,
                BackgroundColor = {Transparency = 0, Color3 = Color3.new(0.37647, 0.38039, 0.38431)},
                BorderWidth = 2 * a1,
                BorderColor = {Transparency = 0, Color3 = Color3.new(1, 1, 1)},
                Width = 16 * a1,
                Height = 16 * a1,
            },
            Badge = {
                BorderRadius = 9999,
                BackgroundColor = {Transparency = 0, Color3 = Color3.new(0, 0.70588, 0.42745)},
                BorderWidth = 2 * a1,
                BorderColor = {Transparency = 0, Color3 = Color3.new(1, 1, 1)},
                Spacing = 4 * a1,
                Height = 16 * a1,
                MinWidth = 16 * a1,
                ContentColor = {Transparency = 0, Color3 = Color3.new(1, 1, 1)},
                Typography = {
                    LineHeight = 1.111,
                    LetterSpacing = 0.01,
                    Font = Enum.Font.BuilderSansMedium,
                    FontSize = 12.6 * a1,
                },
            },
            Label = {
                ContentColor = {Transparency = 0.4, Color3 = Color3.new(0, 0, 0)},
                Typography = {
                    LineHeight = 1.032,
                    LetterSpacing = 0,
                    Font = Enum.Font.BuilderSans,
                    FontSize = 15.12 * a1,
                },
            },
        },
        ControllerBar = {
            BackgroundColor = {Transparency = 0.9, Color3 = Color3.new(0, 0, 0)},
            BorderRadius = {LeadingTop = 9999, TrailingTop = 9999, TrailingBottom = 9999, LeadingBottom = 9999},
            Spacing = {Top = 8 * a1, Trailing = 12 * a1, Bottom = 8 * a1, Leading = 12 * a1},
            Gap = 16 * a1,
        },
        ControllerBarShortcut = {
            Container = {
                Gap = 4 * a1,
                ContentColor = {Transparency = 0, Color3 = Color3.new(0.22353, 0.23137, 0.23922)},
            },
            Icon = {Size = 36 * a1},
            Label = {
                Typography = {
                    LineHeight = 1.032,
                    LetterSpacing = 0.01,
                    Font = Enum.Font.BuilderSansMedium,
                    FontSize = 15.12 * a1,
                },
            },
        },
        SelectionCursor = {
            Inset = 0,
            BorderWidth = 2 * a1,
            Offset = 6 * a1,
            Gradient = {
                Start = {Transparency = 0, Color3 = Color3.new(0.74118, 0.7451, 0.7451)},
                End = {Transparency = 0, Color3 = Color3.new(0.74118, 0.7451, 0.7451)},
            },
        },
        StateLayer = {
            Base = {BorderWidth = 1 * a1},
            Standard = {
                Initialize = {Color = {Transparency = 1, Color3 = Color3.new(0, 0, 0)}},
                Default = {Color = {Transparency = 1, Color3 = Color3.new(0, 0, 0)}},
                Hover = {Color = {Transparency = 0.88, Color3 = Color3.new(0, 0, 0)}},
                Pressed = {Color = {Transparency = 0.8, Color3 = Color3.new(0, 0, 0)}},
                Selected = {Color = {Transparency = 1, Color3 = Color3.new(0, 0, 0)}},
                SelectedPressed = {Color = {Transparency = 0.8, Color3 = Color3.new(0, 0, 0)}},
                Disabled = {Color = {Transparency = 1, Color3 = Color3.new(0, 0, 0)}},
            },
            Lighten = {
                Initialize = {Color = {Transparency = 1, Color3 = Color3.new(0, 0, 0)}},
                Default = {Color = {Transparency = 1, Color3 = Color3.new(0, 0, 0)}},
                Hover = {Color = {Transparency = 0.88, Color3 = Color3.new(1, 1, 1)}},
                Pressed = {Color = {Transparency = 0.8, Color3 = Color3.new(1, 1, 1)}},
                Selected = {Color = {Transparency = 1, Color3 = Color3.new(0, 0, 0)}},
                SelectedPressed = {Color = {Transparency = 0.8, Color3 = Color3.new(1, 1, 1)}},
                Disabled = {Color = {Transparency = 1, Color3 = Color3.new(0, 0, 0)}},
            },
            Inverse = {
                Initialize = {Color = {Transparency = 1, Color3 = Color3.new(0, 0, 0)}},
                Default = {Color = {Transparency = 1, Color3 = Color3.new(0, 0, 0)}},
                Hover = {Color = {Transparency = 0.88, Color3 = Color3.new(1, 1, 1)}},
                Pressed = {Color = {Transparency = 0.8, Color3 = Color3.new(1, 1, 1)}},
                Selected = {Color = {Transparency = 1, Color3 = Color3.new(0, 0, 0)}},
                SelectedPressed = {Color = {Transparency = 0.8, Color3 = Color3.new(1, 1, 1)}},
                Disabled = {Color = {Transparency = 1, Color3 = Color3.new(0, 0, 0)}},
            },
            Darken = {
                Initialize = {Color = {Transparency = 1, Color3 = Color3.new(0, 0, 0)}},
                Default = {Color = {Transparency = 1, Color3 = Color3.new(0, 0, 0)}},
                Hover = {Color = {Transparency = 0.88, Color3 = Color3.new(0, 0, 0)}},
                Pressed = {Color = {Transparency = 0.8, Color3 = Color3.new(0, 0, 0)}},
                Selected = {Color = {Transparency = 1, Color3 = Color3.new(0, 0, 0)}},
                SelectedPressed = {Color = {Transparency = 0.8, Color3 = Color3.new(0, 0, 0)}},
                Disabled = {Color = {Transparency = 1, Color3 = Color3.new(0, 0, 0)}},
            },
        },
        MenuCell = {
            Base = {
                Container = {
                    BorderWidth = 0,
                    Height = 56 * a1,
                    ContentColor = {Transparency = 0, Color3 = Color3.new(0.22353, 0.23137, 0.23922)},
                    BackgroundColor = {Transparency = 0, Color3 = Color3.new(1, 1, 1)},
                    BorderColor = {Transparency = 0.8, Color3 = Color3.new(0.22353, 0.23137, 0.23922)},
                    BorderRadius = {TopLeading = 0, TopTrailing = 0, BottomTrailing = 0, BottomLeading = 0},
                    Spacing = {Top = 0, Bottom = 0, Trailing = 12 * a1, Leading = 12 * a1},
                },
                IconFrame = {Size = 32 * a1},
                TextFrame = {Spacing = {Top = 0, Bottom = 0, Trailing = 12 * a1, Leading = 12 * a1}},
                Text = {
                    Typography = {
                        LineHeight = 1.111,
                        LetterSpacing = 0,
                        Font = Enum.Font.BuilderSansBold,
                        FontSize = 20.16 * a1,
                    },
                },
                CheckFrame = {Size = 32 * a1},
            },
            Divider = {Container = {BorderWidth = 1 * a1}},
            Disabled = {
                Container = {
                    ContentColor = {Transparency = 0.5, Color3 = Color3.new(0.22353, 0.23137, 0.23922)},
                },
            },
            HasRoundBottom = {Container = {BorderRadius = {BottomTrailing = 8 * a1, BottomLeading = 8 * a1}}},
            HasRoundTop = {Container = {BorderRadius = {TopLeading = 8 * a1, TopTrailing = 8 * a1}}},
        },
        BaseMenu = {
            BorderRadius = 8 * a1,
            BackgroundColor = {Transparency = 0, Color3 = Color3.new(1, 1, 1)},
        },
        StatGroup = {Gap = 8 * a1},
        StatItem = {
            Container = {
                Gap = 2 * a1,
                ContentColor = {Transparency = 0.4, Color3 = Color3.new(0, 0, 0)},
            },
            Icon = {Size = 16 * a1},
            Label = {
                Typography = {
                    LineHeight = 1.032,
                    LetterSpacing = 0,
                    Font = Enum.Font.BuilderSans,
                    FontSize = 15.12 * a1,
                },
            },
        },
        MediaTile = {Container = {BorderRadius = 8 * a1}, Icon = {Size = 36 * a1}},
        StatWidget = {
            Container = {
                Gap = 8 * a1,
                ContentColor = {Transparency = 0, Color3 = Color3.new(0.22353, 0.23137, 0.23922)},
            },
            Icon = {Size = 48 * a1},
            DataGroup = {Gap = 0},
            Data = {
                Typography = {
                    LineHeight = 1.032,
                    LetterSpacing = -0.01,
                    Font = Enum.Font.BuilderSansBold,
                    FontSize = 35.28 * a1,
                },
            },
            Label = {
                Typography = {
                    LineHeight = 1.111,
                    LetterSpacing = 0,
                    Font = Enum.Font.BuilderSansBold,
                    FontSize = 20.16 * a1,
                },
            },
        },
        RateCount = {
            Container = {
                Spacing = 8 * a1,
                Gap = 8 * a1,
                BorderRadius = 8 * a1,
                BackgroundColor = {Transparency = 0.7, Color3 = Color3.new(0, 0, 0)},
            },
            ButtonGroup = {Gap = 8 * a1},
        },
        PlayerCount = {
            Container = {
                BorderRadius = 0,
                Spacing = 8 * a1,
                BackgroundColor = {Transparency = 1, Color3 = Color3.new(0, 0, 0)},
            },
        },
        VerticalScrollView = {
            Base = {
                Handle = {
                    BorderRadius = 9999,
                    BackgroundColor = {Transparency = 0.7, Color3 = Color3.new(0, 0, 0)},
                    ContentColor = {Transparency = 0, Color3 = Color3.new(0.22353, 0.23137, 0.23922)},
                },
                Icon = {Size = 36 * a1},
                Track = {Opacity = 0, Spacing = {Top = 4 * a1, Bottom = 4 * a1}},
            },
            Compact = {Handle = {Width = 2 * a1}, Track = {Width = 12 * a1}},
            Wide = {Handle = {Width = 8 * a1}, Track = {Width = 16 * a1}},
            Gamepad = {Handle = {Width = 16 * a1}, Track = {Width = 16 * a1}},
        },
        TextField = {
            Base = {
                Field = {
                    Opacity = 1,
                    BorderColor = {Transparency = 0.8, Color3 = Color3.new(0.22353, 0.23137, 0.23922)},
                    BorderRadius = 8 * a1,
                    Typography = {
                        LineHeight = 1.111,
                        LetterSpacing = 0,
                        Font = Enum.Font.BuilderSans,
                        FontSize = 20.16 * a1,
                    },
                    Spacing = {Leading = 12 * a1, Trailing = 12 * a1},
                    Gap = 8 * a1,
                },
                PlaceholderText = {ContentColor = {Transparency = 0.4, Color3 = Color3.new(0, 0, 0)}},
                FieldValue = {
                    ContentColor = {Transparency = 0, Color3 = Color3.new(0.22353, 0.23137, 0.23922)},
                },
                IconLeading = {
                    ContentColor = {Transparency = 0.4, Color3 = Color3.new(0, 0, 0)},
                    Size = 16 * a1,
                },
            },
            Error = {
                Field = {
                    BorderColor = {Transparency = 0, Color3 = Color3.new(0.96863, 0.29412, 0.32157)},
                },
            },
            Disabled = {Field = {Opacity = 0.32}},
        },
        InputLabel = {
            Base = {
                Opacity = 1,
                Typography = {
                    LineHeight = 1.032,
                    LetterSpacing = 0,
                    Font = Enum.Font.BuilderSans,
                    FontSize = 15.12 * a1,
                },
                ContentColor = {Transparency = 0, Color3 = Color3.new(0.37647, 0.38039, 0.38431)},
                Spacing = {Bottom = 4 * a1},
            },
            Disabled = {Opacity = 0.32},
        },
        HelperText = {
            Base = {
                Opacity = 1,
                Typography = {
                    LineHeight = 1.111,
                    LetterSpacing = 0.01,
                    Font = Enum.Font.BuilderSansMedium,
                    FontSize = 12.6 * a1,
                },
                ContentColor = {Transparency = 0, Color3 = Color3.new(0.37647, 0.38039, 0.38431)},
                Padding = {Top = 4 * a1},
            },
            Error = {ContentColor = {Transparency = 0, Color3 = Color3.new(0.96863, 0.29412, 0.32157)}},
        },
    }
end