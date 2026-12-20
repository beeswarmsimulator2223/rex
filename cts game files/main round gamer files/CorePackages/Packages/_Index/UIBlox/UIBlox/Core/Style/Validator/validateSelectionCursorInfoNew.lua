-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Style.Validator.validateSelectionCursorInfoNew
-- Decompile time: 0.51 ms

local Parent_3 = script.Parent.Parent.Parent.Parent
local t = require(Parent_3.Parent.t)

return t.strictInterface({
    Color = t.Color3,
    AnimatedColor = t.Color3,
    Transparency = t.numberConstrained(0, 1),
    GradientRotationSpeed = t.number,
    GradientColorSequence = t.ColorSequence,
    GradientTransparencySequence = t.NumberSequence,
    Rotation = t.number,
})