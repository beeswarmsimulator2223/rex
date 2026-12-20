-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Style.Validator.validateGradientInfo
-- Decompile time: 0.46 ms

local Parent_4 = script.Parent.Parent.Parent.Parent.Parent
local t = require(Parent_4.t)

return t.strictInterface({
    Color = t.ColorSequence,
    Transparency = t.NumberSequence,
    Rotation = t.number,
    Offset = t.optional(t.Vector2),
})