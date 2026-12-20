-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Style.Validator.validateColorToken
-- Decompile time: 1.33 ms

local Parent_5 = script.Parent
local Parent_4 = Parent_5.Parent.Parent.Parent.Parent
local t = require(Parent_4.t)

return t.strictInterface({
    Color3 = t.Color3,
    Transparency = t.union(t.numberConstrained(0, 1), (require(Parent_5.validateBinding))),
})