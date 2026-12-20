-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.ThemedTextLabel
-- Decompile time: 5.66 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local Cryo = InGameMenuDependencies.Cryo
local t = InGameMenuDependencies.t
local normalizeFontFace = require(CorePackages.Packages.Foundation).Utility.normalizeFontFace
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local Parent_2 = script.Parent.Parent
local GlobalConfig = require(Parent_2.GlobalConfig)
local u30 = {
    Title = "HeadingLarge",
    Header1 = "HeadingSmall",
    Header2 = "TitleLarge",
    SubHeader1 = "TitleLarge",
    Body = "BodyLarge",
    CaptionHeader = "CaptionLarge",
    CaptionSubHeader = "CaptionLarge",
    CaptionBody = "BodySmall",
    Footer = "CaptionSmall",
}
local strictInterface = t.strictInterface
local v1 = {
    themeKey = t.optional(t.string),
    fontKey = t.optional(t.string),
    AnchorPoint = t.optional(t.Vector2),
    LayoutOrder = t.optional(t.integer),
    Position = t.optional(t.UDim2),
    Size = t.optional(t.UDim2),
    Text = t.string,
    TextColor3 = t.optional(t.Color3),
    TextTransparency = t.optional(t.numberConstrained(0, 1)),
    TextWrapped = t.optional(t.boolean),
    TextXAlignment = t.optional(t.enum(Enum.TextXAlignment)),
    TextYAlignment = t.optional(t.enum(Enum.TextYAlignment)),
    TextTruncate = t.optional(t.enum(Enum.TextTruncate)),
    Visible = t.optional(t.boolean),
    ZIndex = t.optional(t.integer),
    AutomaticSize = t.optional(t.enum(Enum.AutomaticSize)),
}
v1[Roact.Children] = (t.optional(t.table))
local u94 = strictInterface(v1)

return function(a1)
    -- Line: 47
    -- upvalues: GlobalConfig (val), u94 (val), withFoundationOrUIBloxStyle (val), u30 (val), normalizeFontFace (val)
    -- upvalues: Cryo (val), Roact (val)
    if GlobalConfig.propValidation then
        assert((u94(a1)))
    end

    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 52
            return {
                Tokens = a1,
                Theme = {
                    BackgroundDefault = {
                        Color = a1.Color.Surface.Surface_0.Color3,
                        Transparency = a1.Color.Surface.Surface_0.Transparency,
                    },
                    BackgroundContrast = {
                        Color = a1.Color.Surface.Surface_100.Color3,
                        Transparency = a1.Color.Surface.Surface_100.Transparency,
                    },
                    BackgroundMuted = {
                        Color = a1.Color.Surface.Surface_200.Color3,
                        Transparency = a1.Color.Surface.Surface_200.Transparency,
                    },
                    BackgroundUIDefault = {
                        Color = a1.Color.Surface.Surface_300.Color3,
                        Transparency = a1.Color.Surface.Surface_300.Transparency,
                    },
                    BackgroundUIContrast = {
                        Color = a1.Color.OverMedia.OverMedia_0.Color3,
                        Transparency = a1.Color.OverMedia.OverMedia_0.Transparency,
                    },
                    BackgroundOnHover = {
                        Color = a1.Color.State.Hover.Color3,
                        Transparency = a1.Color.State.Hover.Transparency,
                    },
                    BackgroundOnPress = {
                        Color = a1.Color.State.Press.Color3,
                        Transparency = a1.Color.State.Press.Transparency,
                    },
                    UIDefault = {
                        Color = a1.Color.Shift.Shift_200.Color3,
                        Transparency = a1.Color.Shift.Shift_200.Transparency,
                    },
                    UIMuted = {
                        Color = a1.Color.Shift.Shift_100.Color3,
                        Transparency = a1.Color.Shift.Shift_100.Transparency,
                    },
                    UIEmphasis = {
                        Color = a1.Color.Shift.Shift_400.Color3,
                        Transparency = a1.Color.Shift.Shift_400.Transparency,
                    },
                    ContextualPrimaryDefault = {
                        Color = a1.Color.ActionEmphasis.Background.Color3,
                        Transparency = a1.Color.ActionEmphasis.Background.Transparency,
                    },
                    ContextualPrimaryContent = {
                        Color = a1.Color.ActionEmphasis.Foreground.Color3,
                        Transparency = a1.Color.ActionEmphasis.Foreground.Transparency,
                    },
                    SystemPrimaryDefault = {
                        Color = a1.Color.ActionSubEmphasis.Background.Color3,
                        Transparency = a1.Color.ActionSubEmphasis.Background.Transparency,
                    },
                    SystemPrimaryContent = {
                        Color = a1.Color.ActionSubEmphasis.Foreground.Color3,
                        Transparency = a1.Color.ActionSubEmphasis.Foreground.Transparency,
                    },
                    IconDefault = {
                        Color = a1.Color.Content.Default.Color3,
                        Transparency = a1.Color.Content.Default.Transparency,
                    },
                    IconEmphasis = {
                        Color = a1.Color.Content.Emphasis.Color3,
                        Transparency = a1.Color.Content.Emphasis.Transparency,
                    },
                    IconOnHover = {
                        Color = a1.Color.Content.Emphasis.Color3,
                        Transparency = a1.Color.Content.Emphasis.Transparency,
                    },
                    TextEmphasis = {
                        Color = a1.Color.Content.Emphasis.Color3,
                        Transparency = a1.Color.Content.Emphasis.Transparency,
                    },
                    TextDefault = {
                        Color = a1.Color.Content.Default.Color3,
                        Transparency = a1.Color.Content.Default.Transparency,
                    },
                    TextMuted = {
                        Color = a1.Color.Content.Muted.Color3,
                        Transparency = a1.Color.Content.Muted.Transparency,
                    },
                    TextLink = {
                        Color = a1.Color.Content.Link.Color3,
                        Transparency = a1.Color.Content.Link.Transparency,
                    },
                    Divider = {
                        Color = a1.Color.Stroke.Emphasis.Color3,
                        Transparency = a1.Color.Stroke.Emphasis.Transparency,
                    },
                    Overlay = {
                        Color = a1.Color.Common.Scrim.Color3,
                        Transparency = a1.Color.Common.Scrim.Transparency,
                    },
                    DropShadow = {
                        Color = a1.Color.Common.Shadow.Color3,
                        Transparency = a1.Color.Common.Shadow.Transparency,
                    },
                    NavigationBar = {
                        Color = a1.Color.Common.NavigationBar.Color3,
                        Transparency = a1.Color.Common.NavigationBar.Transparency,
                    },
                    PlaceHolder = {
                        Color = a1.Color.Common.Shimmer.Color3,
                        Transparency = a1.Color.Common.Shimmer.Transparency,
                    },
                    OnlineStatus = {
                        Color = a1.Color.System.Success.Color3,
                        Transparency = a1.Color.System.Success.Transparency,
                    },
                    OfflineStatus = {
                        Color = a1.Color.System.Neutral.Color3,
                        Transparency = a1.Color.System.Neutral.Transparency,
                    },
                    Success = {
                        Color = a1.Color.System.Success.Color3,
                        Transparency = a1.Color.System.Success.Transparency,
                    },
                    Alert = {
                        Color = a1.Color.System.Alert.Color3,
                        Transparency = a1.Color.System.Alert.Transparency,
                    },
                    Badge = {
                        Color = a1.Color.System.Contrast.Color3,
                        Transparency = a1.Color.System.Contrast.Transparency,
                    },
                    BadgeContent = {
                        Color = a1.Inverse.Content.Emphasis.Color3,
                        Transparency = a1.Inverse.Content.Emphasis.Transparency,
                    },
                    SecondaryContent = {
                        Color = a1.Color.Extended.White.White_70.Color3,
                        Transparency = a1.Color.Extended.White.White_70.Transparency,
                    },
                },
                Font = {
                    BaseSize = 1,
                    Title = {
                        Font = a1.Typography.HeadingLarge.Font,
                        RelativeSize = a1.Typography.HeadingLarge.FontSize,
                    },
                    Header1 = {
                        Font = a1.Typography.HeadingSmall.Font,
                        RelativeSize = a1.Typography.HeadingSmall.FontSize,
                    },
                    Header2 = {
                        Font = a1.Typography.TitleLarge.Font,
                        RelativeSize = a1.Typography.TitleLarge.FontSize,
                    },
                    SubHeader1 = {
                        Font = a1.Typography.TitleLarge.Font,
                        RelativeSize = a1.Typography.TitleLarge.FontSize,
                    },
                    Body = {
                        Font = a1.Typography.BodyLarge.Font,
                        RelativeSize = a1.Typography.BodyLarge.FontSize,
                    },
                    CaptionHeader = {
                        Font = a1.Typography.CaptionLarge.Font,
                        RelativeSize = a1.Typography.CaptionLarge.FontSize,
                    },
                    CaptionSubHeader = {
                        Font = a1.Typography.CaptionLarge.Font,
                        RelativeSize = a1.Typography.CaptionLarge.FontSize,
                    },
                    CaptionBody = {
                        Font = a1.Typography.BodySmall.Font,
                        RelativeSize = a1.Typography.BodySmall.FontSize,
                    },
                    Footer = {
                        Font = a1.Typography.CaptionSmall.Font,
                        RelativeSize = a1.Typography.CaptionSmall.FontSize,
                    },
                },
            }
        end,
        function(a1_2)
            -- Line: 226
            -- upvalues: a1 (val), u30 (upval), normalizeFontFace (upval), Cryo (upval), Roact (upval)
            local v1 = a1_2.Theme[a1.themeKey or "TextDefault"]
            local v2 = a1_2.Font[a1.fontKey or "Body"]

            return Roact.createElement(
                "TextLabel",
                (Cryo.Dictionary.join(
                    {TextColor3 = v1.Color, TextTransparency = v1.Transparency},
                    a1,
                    {
                        BackgroundTransparency = 1,
                        fontKey = Cryo.None,
                        themeKey = Cryo.None,
                        Font = Cryo.None,
                        FontFace = normalizeFontFace((a1_2.Tokens.Typography[u30[a1.fontKey or "Body"]] or v2).Font),
                        TextSize = v2.RelativeSize * a1_2.Font.BaseSize,
                    }
                ))
            )
        end
    )
end