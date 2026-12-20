-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Style.Validator.validateTypographyInfo
-- Decompile time: 0.64 ms

local Parent_4 = script.Parent.Parent.Parent.Parent.Parent
local t = require(Parent_4.t)

return t.strictInterface({
    Font = t.union(t.EnumItem, (require(script.Parent.validateFontFace))),
    FontSize = t.numberMinExclusive(0),
    LineHeight = t.numberMinExclusive(0),
    LetterSpacing = t.number,
})