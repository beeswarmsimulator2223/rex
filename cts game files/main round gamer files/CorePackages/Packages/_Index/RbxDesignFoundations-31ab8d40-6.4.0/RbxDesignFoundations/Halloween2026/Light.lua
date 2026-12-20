-- Script path: game:GetService("CorePackages").Packages._Index["RbxDesignFoundations-31ab8d40-6.4.0"].RbxDesignFoundations.Halloween2026.Light
-- Decompile time: 1.57 ms

local Shared = require(script.Parent.Parent.Shared)
local Colors = require(script.Parent.Colors)

return function(a1) -- Line: 4; upvalues: Shared (val), Colors (val)
    local v1 = Shared.Tokens(a1)
    local v2 = Shared.Typography(a1)

    return {
        Assets = {
            App = {BackgroundImage = "themes/halloween2026_app_background"},
            TopBar = {},
            Wordmark = {Image = "themes/default_top_bar_wordmark", Tinted = true, Height = 20 * a1},
        },
        Color = Shared.withExtended(Colors.Dark()),
        Config = {
            ColorMode = {Name = "Dark", IsDark = "true", IsLight = "false"},
            Text = {
                Font = "rbxasset://fonts/families/BuilderSans.json",
                InverseScale = 0.7936507936507936,
                NominalScale = 1.26,
                Interval = 5.04 * a1,
                Scale = a1,
            },
            Theme = {
                Name = "Halloween2026",
                IsClassic = "false",
                IsDefault = "false",
                IsFoundation = "false",
                IsKids = "false",
                IsUIBlox = "false",
                Text = {
                    Font = "rbxasset://fonts/families/BuilderSans.json",
                    NominalScale = 1.26,
                    FontWeight = {
                        FontWeight_300 = "Light",
                        FontWeight_400 = "Regular",
                        FontWeight_500 = "Medium",
                        FontWeight_600 = "SemiBold",
                        FontWeight_700 = "Bold",
                        FontWeight_800 = "ExtraBold",
                    },
                },
            },
            UI = {Interval = 4, StrokeBase = 1, Scale = a1},
        },
        DarkMode = Colors.Dark(),
        Ease = v1.Ease,
        FontSize = v2.FontSize,
        FontWeight = v2.FontWeight,
        Gap = v1.Gap,
        Gutter = v1.Gutter,
        IconSize = v1.IconSize,
        InputSize = v1.InputSize,
        Inverse = Colors.Light(),
        LetterSpacing = v1.LetterSpacing,
        LightMode = Colors.Light(),
        LineHeight = v2.LineHeight,
        Margin = v1.Margin,
        Padding = v1.Padding,
        Platform = v1.Platform,
        Radius = v1.Radius,
        Size = v1.Size,
        Stroke = v1.Stroke,
        Time = v1.Time,
        ToggleSize = v1.ToggleSize,
        Typography = v2.Typography,
    }
end