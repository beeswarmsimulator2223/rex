-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Style.Validator.validateFontInfo
-- Decompile time: 0.65 ms

local Parent_4 = script.Parent.Parent.Parent.Parent.Parent
local t = require(Parent_4.t)
local validateFontFace = require(script.Parent.validateFontFace)

return t.strictInterface({
    RelativeSize = t.numberMinExclusive(0),
    RelativeMinSize = t.numberMinExclusive(0),
    Font = t.union(t.EnumItem, validateFontFace),
    FontFace = t.optional(validateFontFace),
})