-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Menu.validateMotorOptionProps
-- Decompile time: 0.58 ms

local Parent_3 = script.Parent.Parent.Parent.Parent
local t = require(Parent_3.t)

return t.strictInterface({
    targetValue = t.number,
    springParams = t.optional(
        t.strictInterface({frequency = t.number, dampingRatio = t.number})
    ),
})