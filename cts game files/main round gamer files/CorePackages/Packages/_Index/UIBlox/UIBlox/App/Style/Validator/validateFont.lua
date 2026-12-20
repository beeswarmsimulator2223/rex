-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Style.Validator.validateFont
-- Decompile time: 1.10 ms

local Parent = script.Parent.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local t = require(Parent_2.t)
local validateFontInfo = require(Parent.Core.Style.Validator.validateFontInfo)

return t.union(
    t.strictInterface({
        BaseSize = t.numberMinExclusive(0),
        Title = validateFontInfo,
        Header1 = validateFontInfo,
        Header2 = validateFontInfo,
        SubHeader1 = validateFontInfo,
        Body = validateFontInfo,
        CaptionHeader = validateFontInfo,
        CaptionSubHeader = validateFontInfo,
        CaptionBody = validateFontInfo,
        Footer = validateFontInfo,
    }),
    (t.strictInterface({
        BaseSize = t.numberMinExclusive(0),
        Title = validateFontInfo,
        Header1 = validateFontInfo,
        Header2 = validateFontInfo,
        SubHeader1 = validateFontInfo,
        Body = validateFontInfo,
        CaptionHeader = validateFontInfo,
        CaptionSubHeader = validateFontInfo,
        CaptionBody = validateFontInfo,
        Footer = validateFontInfo,
        HeadingLarge = validateFontInfo,
        HeadingSmall = validateFontInfo,
        TitleLarge = validateFontInfo,
        BodyLarge = validateFontInfo,
        CaptionLarge = validateFontInfo,
        BodySmall = validateFontInfo,
        CaptionSmall = validateFontInfo,
    }))
)