-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Style.Validator.validateStyle
-- Decompile time: 0.82 ms

local Parent_5 = script.Parent
local Parent_4 = Parent_5.Parent.Parent.Parent.Parent
local t = require(Parent_4.t)

return (t.strictInterface({
    Theme = t.optional((require(Parent_5.validateTheme))),
    Font = t.optional((require(Parent_5.validateFont))),
    Tokens = t.optional(t.any),
    Settings = t.optional((require(Parent_5.validateSettings))),
}))