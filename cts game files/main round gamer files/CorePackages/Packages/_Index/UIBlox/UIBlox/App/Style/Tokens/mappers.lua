-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Style.Tokens.mappers
-- Decompile time: 3.93 ms

local Parent = script.Parent.Parent
local Parent_4 = Parent.Parent.Parent.Parent
local Cryo = require(Parent_4.Cryo)

require(script.Parent.Types)
require(Parent.StyleTypes)

local function getOnHoverColor(a1, a2) -- Line: 32
    local Hover = a2.Color.State.Hover

    if Hover.Transparency == 1 then
        return {Color3 = a1.Color3, Transparency = a1.Transparency}
    end

    if a1.Color3 ~= nil and a1.Transparency ~= 1 then
        return {
            Color3 = a1.Color3:Lerp(Hover.Color3, 1 - Hover.Transparency),
            Transparency = a1.Transparency,
        }
    end

    return {Color3 = Hover.Color3, Transparency = Hover.Transparency}
end

local u20 = {
    "Color",
    "Config",
    "DarkMode",
    "Ease",
    "LightMode",
    "Inverse",
    "Size",
    "Padding",
    "Margin",
    "Gap",
    "Gutter",
    "Radius",
    "Stroke",
    "LineHeight",
    "FontSize",
    "FontWeight",
    "Time",
    "Typography",
}

return {
    mapColorTokensToFoundation = function(a1, a2) -- Line: 18; upvalues: Cryo (val)
        local Semantic = a2.Semantic

        if Semantic then
            a1.Semantic.Color = Cryo.Dictionary.join(a1.Semantic.Color, Semantic.Color)
        end

        return a1
    end,
    mapThemeToFoundation = function(a1, a2) -- Line: 53; upvalues: getOnHoverColor (val), Cryo (val)
        return (Cryo.Dictionary.join(
            a1,
            Cryo.Dictionary.map(
                {
                    BackgroundDefault = a2.Color.Surface.Surface_0,
                    BackgroundContrast = a2.Color.Surface.Surface_100,
                    BackgroundMuted = a2.Color.Surface.Surface_200,
                    BackgroundUIDefault = a2.Color.Surface.Surface_300,
                    BackgroundUIContrast = a2.Color.OverMedia.OverMedia_0,
                    BackgroundOnHover = a2.Color.State.Hover,
                    BackgroundOnPress = a2.Color.State.Press,
                    UIDefault = a2.Color.Shift.Shift_200,
                    UIMuted = a2.Color.Shift.Shift_100,
                    UIEmphasis = a2.Color.Shift.Shift_400,
                    ContextualPrimaryDefault = a2.Color.ActionEmphasis.Background,
                    ContextualPrimaryOnHover = getOnHoverColor(a2.Color.ActionEmphasis.Background, a2),
                    ContextualPrimaryContent = a2.Color.ActionEmphasis.Foreground,
                    SystemPrimaryDefault = a2.Color.ActionSubEmphasis.Background,
                    SystemPrimaryOnHover = getOnHoverColor(a2.Color.ActionSubEmphasis.Background, a2),
                    SystemPrimaryContent = a2.Color.ActionSubEmphasis.Foreground,
                    IconDefault = a2.Color.Content.Default,
                    IconEmphasis = a2.Color.Content.Emphasis,
                    IconOnHover = a2.Color.Content.Emphasis,
                    TextEmphasis = a2.Color.Content.Emphasis,
                    TextDefault = a2.Color.Content.Default,
                    TextMuted = a2.Color.Content.Muted,
                    TextLink = a2.Color.Content.Link,
                    Divider = a2.Color.Stroke.Emphasis,
                    Overlay = a2.Color.Common.Scrim,
                    DropShadow = a2.Color.Common.Shadow,
                    NavigationBar = a2.Color.Common.NavigationBar,
                    PlaceHolder = a2.Color.Common.Shimmer,
                    OnlineStatus = a2.Color.System.Success,
                    OfflineStatus = a2.Color.System.Neutral,
                    Success = a2.Color.System.Success,
                    Alert = a2.Color.System.Alert,
                    Badge = a2.Color.System.Contrast,
                    BadgeContent = a2.Inverse.Content.Emphasis,
                },
                function(a1) -- Line: 93
                    return {Color = a1.Color3, Transparency = a1.Transparency}
                end
            )
        ))
    end,
    addFoundationFlatKeys = function(a1, a2) -- Line: 126; upvalues: u20 (val)
        for i, j in u20 do
            a1[j] = a2[j]
        end

        return a1
    end,
}