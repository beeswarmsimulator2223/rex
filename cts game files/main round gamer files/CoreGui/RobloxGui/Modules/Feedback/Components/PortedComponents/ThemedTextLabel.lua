-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Feedback.Components.PortedComponents.ThemedTextLabel
-- Decompile time: 3.89 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local Cryo = InGameMenuDependencies.Cryo
local UIBlox = require(CorePackages.Packages.UIBlox)
local Foundation = require(CorePackages.Packages.Foundation)
local t = InGameMenuDependencies.t
local withStyle = UIBlox.Core.Style.withStyle
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local Parent_3 = script.Parent.Parent.Parent
local GlobalConfig = require(Parent_3.GlobalConfig)
local u32 = {
    Title = "HeadingLarge",
    Header1 = "HeadingSmall",
    Header2 = "TitleLarge",
    SubHeader1 = "TitleLarge",
    Body = "BodyLarge",
    CaptionHeader = "CaptionMedium",
    CaptionSubHeader = "CaptionMedium",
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
local u96 = strictInterface(v1)

return function(a1)
    -- Line: 49
    -- upvalues: GlobalConfig (val), u96 (val), withStyle (val), Cryo (val), normalizeFontFace (val), u32 (val)
    -- upvalues: Roact (val)
    if GlobalConfig.propValidation then
        assert((u96(a1)))
    end

    return withStyle(function(a1_2)
        -- Line: 53
        -- upvalues: a1 (val), Cryo (upval), normalizeFontFace (upval), u32 (upval), Roact (upval)
        local v1 = a1_2.Theme[a1.themeKey or "TextDefault"]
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
                    FontFace = normalizeFontFace(a1_2.Tokens.Typography[u32[a1.fontKey or "Body"]].Font),
                    TextSize = a1_2.Font[a1.fontKey or "Body"].RelativeSize
                        * a1_2.Font.BaseSize,
                }
            ))
        )
    end)
end