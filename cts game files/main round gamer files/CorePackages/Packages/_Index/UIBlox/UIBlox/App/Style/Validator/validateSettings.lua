-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Style.Validator.validateSettings
-- Decompile time: 0.83 ms

local Parent = script.Parent.Parent.Parent.Parent.Parent
local EnablePreferredTextSizeSetting = require(Parent.UIBlox.Core.Utility.GetEngineFeatureSafe)("EnablePreferredTextSizeSetting")
local t = require(Parent.t)

return (t.strictInterface({
    PreferredTransparency = t.optional(t.number),
    ReducedMotion = t.optional(t.boolean),
    PreferredTextSize = if not EnablePreferredTextSizeSetting then
        nil
    else
        t.optional(t.enum(Enum.PreferredTextSize)),
    Scale = t.optional(t.number),
}))