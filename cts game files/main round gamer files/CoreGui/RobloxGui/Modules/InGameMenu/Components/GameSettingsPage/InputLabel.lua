-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.GameSettingsPage.InputLabel
-- Decompile time: 2.07 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local Parent = script.Parent.Parent.Parent
local GlobalConfig = require(Parent.GlobalConfig)
local ThemedTextLabel = require(Parent.Components.ThemedTextLabel)
local withLocalization = require(Parent.Localization.withLocalization)
local u41 = t.strictInterface({
    AnchorPoint = t.optional(t.Vector2),
    Position = t.optional(t.UDim2),
    Size = t.optional(t.UDim2),
    localizationKey = t.string,
    LayoutOrder = t.optional(t.number),
})

return function(a1)
    -- Line: 22
    -- upvalues: GlobalConfig (val), u41 (val), withLocalization (val), Roact (val), ThemedTextLabel (val)
    if GlobalConfig.propValidation then
        assert((u41(a1)))
    end

    return withLocalization({text = a1.localizationKey})(function(a1_2)
        -- Line: 29
        -- upvalues: Roact (upval), ThemedTextLabel (upval), a1 (val)
        local createElement = Roact.createElement
        local v1 = ThemedTextLabel
        local v2 = {fontKey = "Body", themeKey = "TextDefault", LayoutOrder = a1.LayoutOrder}
        local AnchorPoint = a1.AnchorPoint or Vector2.new(0, 0.5)
        v2.AnchorPoint = AnchorPoint
        local Position = a1.Position or UDim2.new(0, 0, 0.5, 0)
        v2.Position = Position
        local Size = a1.Size or UDim2.new(1, -72, 0.5, 0)
        v2.Size = Size
        v2.Text = a1_2.text
        v2.TextTruncate = Enum.TextTruncate.AtEnd
        v2.TextXAlignment = Enum.TextXAlignment.Left

        return createElement(v1, v2)
    end)
end