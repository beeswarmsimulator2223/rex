-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Feedback.Components.PortedComponents.Divider
-- Decompile time: 1.44 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local UIBlox = require(CorePackages.Packages.UIBlox)
local Cryo = InGameMenuDependencies.Cryo
local t = InGameMenuDependencies.t
local withStyle = UIBlox.Core.Style.withStyle
local Parent_3 = script.Parent.Parent.Parent
local GlobalConfig = require(Parent_3.GlobalConfig)
local u43 = t.strictInterface({
    Size = t.optional(t.UDim2),
    Position = t.optional(t.UDim2),
    AnchorPoint = t.optional(t.Vector2),
    LayoutOrder = t.optional(t.integer),
    Visible = t.optional(t.boolean),
})

return function(a1) -- Line: 23; upvalues: GlobalConfig (val), u43 (val), withStyle (val), Roact (val), Cryo (val)
    if GlobalConfig.propValidation then
        assert((u43(a1)))
    end

    return withStyle(function(a1_2) -- Line: 28; upvalues: Roact (upval), Cryo (upval), a1 (val)
        return Roact.createElement(
            "Frame",
            Cryo.Dictionary.join(
                {Size = UDim2.new(1, 0, 0, 1)},
                a1,
                {
                    BorderSizePixel = 0,
                    BackgroundColor3 = a1_2.Theme.Divider.Color,
                    BackgroundTransparency = a1_2.Theme.Divider.Transparency,
                }
            )
        )
    end)
end