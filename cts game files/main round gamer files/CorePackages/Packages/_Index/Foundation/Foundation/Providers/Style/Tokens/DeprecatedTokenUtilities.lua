-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Style.Tokens.DeprecatedTokenUtilities
-- Decompile time: 5.31 ms

local cloneTokenValue

function cloneTokenValue(a1) -- Line: 1; upvalues: cloneTokenValue (val)
    if type(a1) ~= "table" then
        return a1
    end

    local v1 = {}

    for i, j in a1 do
        v1[i] = (cloneTokenValue(j))
    end

    return v1
end

return {
    getDeprecatedSemanticTokens = function(a1, a2) -- Line: 14; upvalues: cloneTokenValue (val); types: a2: number
        return (cloneTokenValue({
            Color = {
                Background = {
                    Default = a1.Color.Surface.Surface_0,
                    Contrast = a1.Color.Surface.Surface_100,
                    Muted = a1.Color.Surface.Surface_200,
                    OnHover = a1.Color.State.Hover,
                    OnPress = a1.Color.State.Press,
                },
                BackgroundUi = {
                    Default = a1.Color.Surface.Surface_300,
                    Contrast = a1.Color.OverMedia.OverMedia_0,
                },
                Ui = {
                    Default = a1.Color.Shift.Shift_200,
                    Muted = a1.Color.Shift.Shift_100,
                    Emphasis = a1.Color.Shift.Shift_400,
                },
                Focus = {
                    Start = a1.Color.Selection.Start,
                    End = a1.Color.Selection.End,
                    Gradient = a1.Color.Selection.Start,
                },
                State = {
                    Standard = {
                        Default = a1.Color.State.Idle,
                        Hover = a1.Color.State.Hover,
                        Pressed = a1.Color.State.Press,
                    },
                    Inverse = {
                        Default = a1.Inverse.State.Idle,
                        Hover = a1.Inverse.State.Hover,
                        Pressed = a1.Inverse.State.Press,
                    },
                    Darken = {
                        Default = a1.LightMode.State.Idle,
                        Hover = a1.LightMode.State.Hover,
                        Pressed = a1.LightMode.State.Press,
                    },
                    Lighten = {
                        Default = a1.DarkMode.State.Idle,
                        Hover = a1.DarkMode.State.Hover,
                        Pressed = a1.DarkMode.State.Press,
                    },
                },
                Text = {
                    Emphasis = a1.Color.Content.Emphasis,
                    Default = a1.Color.Content.Default,
                    Muted = a1.Color.Content.Muted,
                    Link = a1.Color.Content.Link,
                    Inverse = a1.Inverse.Content.Default,
                },
                Icon = {
                    Emphasis = a1.Color.Content.Emphasis,
                    Default = a1.Color.Content.Default,
                    OnHover = a1.Color.Content.Emphasis,
                },
                Common = {
                    Divider = a1.Color.Stroke.Emphasis,
                    Overlay = a1.Color.Common.Scrim,
                    DropShadow = a1.Color.Common.Shadow,
                    NavigationBar = a1.Color.Common.NavigationBar,
                    Placeholder = a1.Color.Common.Shimmer,
                    Badge = a1.Color.System.Contrast,
                    BadgeContent = a1.Inverse.Content.Emphasis,
                    Online = a1.Color.System.Success,
                    Offline = a1.Color.System.Neutral,
                    Alert = a1.Color.System.Alert,
                    Success = a1.Color.System.Success,
                },
                Action = {
                    PrimaryBrand = {
                        Background = a1.Color.ActionEmphasis.Background,
                        Content = a1.Color.ActionEmphasis.Foreground,
                        Border = a1.Color.ActionEmphasis.Border,
                    },
                    Primary = {
                        Background = a1.Color.ActionSubEmphasis.Background,
                        Content = a1.Color.ActionSubEmphasis.Foreground,
                        Border = a1.Color.ActionSubEmphasis.Border,
                    },
                    Secondary = {
                        Background = a1.Color.ActionSubtle.Background,
                        Content = a1.Color.ActionSubtle.Foreground,
                        Border = a1.Color.ActionSubtle.Border,
                    },
                    Subtle = {
                        Background = a1.Color.ActionLink.Background,
                        Content = a1.Color.ActionLink.Foreground,
                        Border = a1.Color.ActionLink.Border,
                    },
                    Alert = {
                        Background = a1.Color.ActionAlert.Background,
                        Content = a1.Color.ActionAlert.Foreground,
                        Border = a1.Color.ActionAlert.Border,
                    },
                },
            },
            Icon = {
                Size = {
                    Small = a1.Size.Size_400,
                    Medium = a1.Size.Size_900,
                    Large = a1.Size.Size_1200,
                    XLarge = a1.Size.Size_2400,
                    XXLarge = a2 * 192,
                },
            },
            Offset = {Focus = {Standard = a1.Size.Size_150, Inset = a1.Size.Size_0}},
            Opacity = {State = {Lighten = {Hover = 0.88, Pressed = 0.8}, Darken = {Hover = 0.88, Pressed = 0.8}}},
            Radius = {
                None = a1.Radius.None,
                Small = a1.Radius.Small,
                Medium = a1.Radius.Medium,
                Large = a1.Size.Size_300,
                XLarge = a1.Radius.Large,
                Circle = a1.Radius.Circle,
            },
            Stroke = {Input = a1.Stroke.Standard, Focus = a1.Stroke.Thick},
            Typography = {
                Title = {
                    Font = a1.Typography.HeadingLarge.Font,
                    FontSize = a1.Typography.HeadingLarge.FontSize,
                    LetterSpacing = a1.Typography.HeadingLarge.LetterSpacing,
                    LineHeight = a1.LineHeight.LineHeight_130,
                },
                Header = {
                    Font = a1.Typography.HeadingSmall.Font,
                    FontSize = a1.Typography.HeadingSmall.FontSize,
                    LetterSpacing = a1.Typography.HeadingSmall.LetterSpacing,
                    LineHeight = a1.Typography.HeadingSmall.LineHeight,
                },
                Subheader = {
                    Font = a1.Typography.TitleLarge.Font,
                    FontSize = a1.Typography.TitleLarge.FontSize,
                    LetterSpacing = a1.Typography.TitleLarge.LetterSpacing,
                    LineHeight = a1.Typography.TitleLarge.LineHeight,
                },
                Body = {
                    Font = a1.Typography.BodyLarge.Font,
                    FontSize = a1.Typography.BodyLarge.FontSize,
                    LetterSpacing = a1.Typography.BodyLarge.LetterSpacing,
                    LineHeight = a1.Typography.BodyLarge.LineHeight,
                },
                CaptionHeader = {
                    Font = a1.Typography.CaptionLarge.Font,
                    FontSize = a1.FontSize.FontSize_300,
                    LetterSpacing = a1.Typography.BodyLarge.LetterSpacing,
                    LineHeight = a1.LineHeight.LineHeight_130,
                },
                CaptionBody = {
                    Font = a1.Typography.BodySmall.Font,
                    FontSize = a1.Typography.BodySmall.FontSize,
                    LetterSpacing = a1.Typography.BodySmall.LetterSpacing,
                    LineHeight = a1.LineHeight.LineHeight_130,
                },
                Footer = {
                    Font = a1.Typography.CaptionSmall.Font,
                    FontSize = a1.Typography.CaptionSmall.FontSize,
                    LetterSpacing = a1.Typography.BodyLarge.LetterSpacing,
                    LineHeight = a1.Typography.CaptionSmall.LineHeight,
                },
            },
        }))
    end,
}